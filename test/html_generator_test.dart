// Copyright (c) 2020, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

import 'package:analyzer/file_system/file_system.dart';
import 'package:analyzer/file_system/memory_file_system.dart';
import 'package:analyzer_testing/utilities/extensions/resource_provider.dart';
import 'package:dartdoc/src/dartdoc.dart' show DartdocFileWriter;
import 'package:dartdoc/src/dartdoc_options.dart';
import 'package:dartdoc/src/failure.dart';
import 'package:dartdoc/src/generator/generator.dart';
import 'package:dartdoc/src/generator/generator_backend.dart';
import 'package:dartdoc/src/generator/html_generator_backend.dart';
import 'package:dartdoc/src/generator/html_resources.g.dart';
import 'package:dartdoc/src/generator/templates.dart';
import 'package:dartdoc/src/model/library.dart';
import 'package:dartdoc/src/package_meta.dart';
import 'package:dartdoc/src/warnings.dart';
import 'package:html/parser.dart' as html_parser;
import 'package:path/path.dart' as path;
import 'package:test/test.dart';

import 'src/utils.dart' as utils;

void main() {
  group(
    'HTML generator tests',
    onPlatform: {
      'windows': Skip('Tests do not work on Windows after NNBD conversion'),
    },
    () {
      late MemoryResourceProvider resourceProvider;
      late path.Context pathContext;

      late PackageMetaProvider packageMetaProvider;

      final Templates templates = HtmlAotTemplates();
      late Generator generator;

      late Folder projectRoot;
      late String projectPath;

      setUp(() async {
        packageMetaProvider = utils.testPackageMetaProvider;
        resourceProvider =
            packageMetaProvider.resourceProvider as MemoryResourceProvider;
        pathContext = resourceProvider.pathContext;
        await utils.writeDartdocResources(resourceProvider);

        var optionRoot = DartdocOptionRoot.fromOptionGenerators('dartdoc', [
          createDartdocOptions,
          createGeneratorOptions,
        ], packageMetaProvider);
        optionRoot.parseArguments([]);

        var defaultContext =
            DartdocGeneratorOptionContext.fromDefaultContextLocation(
              optionRoot,
              resourceProvider,
            );
        var options = DartdocGeneratorBackendOptions.fromContext(
          defaultContext,
        );
        projectRoot = utils.writePackage('my_package', resourceProvider);
        projectPath = projectRoot.path;
        var outputPath = projectRoot.getFolder('doc').path;
        var writer = DartdocFileWriter(outputPath, resourceProvider);

        generator = Generator(
          HtmlGeneratorBackend(options, templates, writer, resourceProvider),
        );
      });

      File getConvertedFile(String filePath) => resourceProvider.getFile(
        ResourceProviderExtension(resourceProvider).convertPath(filePath),
      );

      tearDown(clearPackageMetaCache);

      test('a null package has some assets', () async {
        await generator.generate(null);
        var outputPath = projectRoot.getFolder('doc').path;
        var output = resourceProvider.getFolder(
          pathContext.join(outputPath, 'static-assets'),
        );
        expect(output, doesExist);

        for (var resource in resourceNames) {
          expect(
            resourceProvider.getFile(pathContext.join(output.path, resource)),
            doesExist,
          );
        }
      });

      test(
        'libraries with no duplicates are not warned about',
        onPlatform: {'windows': Skip('Test does not work on Windows (#2446)')},
        () async {
          getConvertedFile('$projectPath/lib/a.dart')
              .writeAsStringSync('library a;');
          getConvertedFile('$projectPath/lib/b.dart')
              .writeAsStringSync('library b;');
          var packageGraph = await utils.bootBasicPackage(
            projectPath,
            packageMetaProvider,
          );
          await generator.generate(packageGraph);

          expect(packageGraph.packageWarningCounter.errorCount, 0);
        },
      );

      test(
        'libraries with duplicate names are warned about',
        onPlatform: {'windows': Skip('Test does not work on Windows (#2446)')},
        () async {
          getConvertedFile('$projectPath/lib/a.dart')
              .writeAsStringSync('library a;');
          getConvertedFile('$projectPath/lib/b.dart')
              .writeAsStringSync('library a;');
          var packageGraph = await utils.bootBasicPackage(
            projectPath,
            packageMetaProvider,
          );
          await generator.generate(packageGraph);

          var expectedPath = pathContext.join('a', 'a-library.html');
          expect(
            packageGraph.localPublicLibraries,
            anyElement(
              (Library l) => packageGraph.packageWarningCounter.hasWarning(
                l,
                PackageWarning.duplicateFile,
                expectedPath,
              ),
            ),
          );
        },
      );

      test(
        'generated pages render enabled search inputs inside .tt-wrapper for '
        'lazy search',
        onPlatform: {'windows': Skip('Test does not work on Windows (#2446)')},
        () async {
          getConvertedFile('$projectPath/lib/a.dart').writeAsStringSync('''
library a;

/// Returns [Future] of [int].
Future<int> fetchCount() async => 0;
''');
          var packageGraph = await utils.bootBasicPackage(
            projectPath,
            packageMetaProvider,
          );
          await generator.generate(packageGraph);

          var outputPath = projectRoot.getFolder('doc').path;
          var libDoc = html_parser.parse(
            resourceProvider
                .getFile(pathContext.join(outputPath, 'a', 'fetchCount.html'))
                .readAsStringSync(),
          );
          var errorDoc = html_parser.parse(
            resourceProvider
                .getFile(pathContext.join(outputPath, '__404error.html'))
                .readAsStringSync(),
          );

          // All search inputs ship enabled inside `.tt-wrapper` so lazy search
          // neither deadlocks focus nor detaches active inputs.
          for (var input in [
            libDoc.querySelector('#search-box'),
            libDoc.querySelector('#search-sidebar'),
            errorDoc.querySelector('#search-body'),
          ]) {
            expect(input, isNotNull);
            expect(input!.attributes.containsKey('disabled'), isFalse);
            expect(input.attributes['aria-label'], 'Search API Docs');
            expect(
              input.classes,
              containsAll(['form-control', 'typeahead', 'tt-input']),
            );
            expect(input.parent?.classes, contains('tt-wrapper'));
          }
        },
      );

      test(
        'generated pages use inline SVG icons, not the Material Symbols font',
        onPlatform: {'windows': Skip('Test does not work on Windows (#2446)')},
        () async {
          getConvertedFile('$projectPath/lib/a.dart')
              .writeAsStringSync('library a;');
          var packageGraph = await utils.bootBasicPackage(
            projectPath,
            packageMetaProvider,
          );
          await generator.generate(packageGraph);

          var content = resourceProvider
              .getFile(
                pathContext.join(
                  projectRoot.getFolder('doc').path,
                  'a',
                  'index.html',
                ),
              )
              .readAsStringSync();
          expect(content, isNot(contains('Material+Symbols')));
          expect(content, isNot(contains('material-symbols-outlined')));
          expect(
            content,
            contains('<svg class="dartdoc-icon" id="dark-theme-button"'),
          );
        },
      );

      test(
        'a category name cannot write outside of the output directory',
        onPlatform: {'windows': Skip('Test does not work on Windows (#2446)')},
        () async {
          getConvertedFile('$projectPath/dartdoc_options.yaml')
              .writeAsStringSync('''
dartdoc:
  categories:
    "../../escaped":
      markdown: doc/escaped.md
''');
          getConvertedFile('$projectPath/doc/escaped.md')
              .writeAsStringSync('# Escaped');
          getConvertedFile('$projectPath/lib/a.dart').writeAsStringSync('''
/// {@category ../../escaped}
class A {}
''');
          var packageGraph = await utils.bootBasicPackage(
            projectPath,
            packageMetaProvider,
          );

          await expectLater(
            generator.generate(packageGraph),
            throwsA(
              const TypeMatcher<DartdocFailure>().having(
                (e) => e.message,
                'message',
                contains('outside of the output directory'),
              ),
            ),
          );
          expect(
            getConvertedFile('$projectPath/escaped-topic.html').exists,
            isFalse,
          );
        },
      );

      test(
        'generated pages link the Dart SDK to unversioned canonical URLs',
        onPlatform: {'windows': Skip('Test does not work on Windows (#2446)')},
        () async {
          getConvertedFile('$projectPath/lib/a.dart').writeAsStringSync('''
library a;

/// Returns [Future] of [int].
Future<int> fetchCount() async => 0;
''');
          var packageGraph = await utils.bootBasicPackage(
            projectPath,
            packageMetaProvider,
            additionalArguments: ['--link-to-remote'],
          );
          await generator.generate(packageGraph);

          var outputPath = projectRoot.getFolder('doc').path;
          var content = resourceProvider
              .getFile(pathContext.join(outputPath, 'a', 'fetchCount.html'))
              .readAsStringSync();
          expect(
            content,
            contains('href="https://api.dart.dev/dart-core/int-class.html"'),
          );
        },
      );

      test(
        'generated pages defer scripts and pick the theme inline',
        onPlatform: {'windows': Skip('Test does not work on Windows (#2446)')},
        () async {
          getConvertedFile('$projectPath/lib/a.dart').writeAsStringSync('''
library a;

/// Returns [Future] of [int].
Future<int> fetchCount() async => 0;
''');
          var packageGraph = await utils.bootBasicPackage(
            projectPath,
            packageMetaProvider,
          );
          await generator.generate(packageGraph);

          var outputPath = projectRoot.getFolder('doc').path;
          var libDoc = html_parser.parse(
            resourceProvider
                .getFile(pathContext.join(outputPath, 'a', 'fetchCount.html'))
                .readAsStringSync(),
          );

          var externalScripts = libDoc.querySelectorAll('script[src]');
          expect(externalScripts, isNotEmpty);
          for (var script in externalScripts) {
            expect(script.attributes.containsKey('defer'), isTrue);
          }
          var firstBodyChild = libDoc.body!.children.first;
          expect(firstBodyChild.localName, 'script');
          expect(firstBodyChild.text, contains('colorTheme'));
          expect(firstBodyChild.text, contains('dark-theme'));
          expect(firstBodyChild.text, contains('prefers-color-scheme: dark'));
        },
      );

      test(
        'redirect stubs use rel-canonical-prefix and unescaped relative hrefs',
        onPlatform: {'windows': Skip('Test does not work on Windows (#2446)')},
        () async {
          const prefix = 'https://example.com/docs';
          var optionRoot = DartdocOptionRoot.fromOptionGenerators('dartdoc', [
            createDartdocOptions,
            createGeneratorOptions,
          ], packageMetaProvider);
          optionRoot.parseArguments(['--rel-canonical-prefix', prefix]);

          var defaultContext =
              DartdocGeneratorOptionContext.fromDefaultContextLocation(
                optionRoot,
                resourceProvider,
              );
          var options = DartdocGeneratorBackendOptions.fromContext(
            defaultContext,
          );
          var outputPath = projectRoot.getFolder('doc').path;
          var writer = DartdocFileWriter(outputPath, resourceProvider);
          var canonicalGenerator = Generator(
            HtmlGeneratorBackend(options, templates, writer, resourceProvider),
          );

          getConvertedFile('$projectPath/dartdoc_options.yaml')
              .writeAsStringSync('''
dartdoc:
  categories:
    cat1:
      markdown: one.md
      displayName: One
''');
          getConvertedFile('$projectPath/one.md').writeAsStringSync('# One');
          getConvertedFile('$projectPath/lib/a.dart').writeAsStringSync('''
/// {@category cat1}
library a;

class A {}
''');
          var packageGraph = await utils.bootBasicPackage(
            projectPath,
            packageMetaProvider,
          );
          await canonicalGenerator.generate(packageGraph);

          var libraryRedirect = resourceProvider
              .getFile(pathContext.join(outputPath, 'a', 'a-library.html'))
              .readAsStringSync();
          expect(
            libraryRedirect,
            contains('<link rel="canonical" href="$prefix/a/" />'),
          );
          expect(
            libraryRedirect,
            contains('<meta http-equiv="refresh" content="0; url=../a/" />'),
          );
          expect(libraryRedirect, contains('<a href="../a/">New URL</a>'));
          expect(libraryRedirect, isNot(contains('&#47;')));

          var categoryRedirect = resourceProvider
              .getFile(pathContext.join(outputPath, 'topics', 'One-topic.html'))
              .readAsStringSync();
          expect(
            categoryRedirect,
            contains(
              '<link rel="canonical" href="$prefix/topics/cat1-topic.html" />',
            ),
          );
          expect(
            categoryRedirect,
            contains(
              '<meta http-equiv="refresh" content="0; url=../topics/cat1-topic.html" />',
            ),
          );
          expect(
            categoryRedirect,
            contains('<a href="../topics/cat1-topic.html">New URL</a>'),
          );
          expect(categoryRedirect, isNot(contains('&#47;')));
        },
      );

      test(
        'redirect stubs emit unescaped relative canonicals without prefix',
        onPlatform: {'windows': Skip('Test does not work on Windows (#2446)')},
        () async {
          getConvertedFile('$projectPath/dartdoc_options.yaml')
              .writeAsStringSync('''
dartdoc:
  categories:
    cat1:
      markdown: one.md
      displayName: One
''');
          getConvertedFile('$projectPath/one.md').writeAsStringSync('# One');
          getConvertedFile('$projectPath/lib/a.dart').writeAsStringSync('''
/// {@category cat1}
library a;

class A {}
''');
          var packageGraph = await utils.bootBasicPackage(
            projectPath,
            packageMetaProvider,
          );
          await generator.generate(packageGraph);

          var outputPath = projectRoot.getFolder('doc').path;
          var libraryRedirect = resourceProvider
              .getFile(pathContext.join(outputPath, 'a', 'a-library.html'))
              .readAsStringSync();
          expect(
            libraryRedirect,
            contains('<link rel="canonical" href="../a/" />'),
          );
          expect(libraryRedirect, isNot(contains('&#47;')));

          var categoryRedirect = resourceProvider
              .getFile(pathContext.join(outputPath, 'topics', 'One-topic.html'))
              .readAsStringSync();
          expect(
            categoryRedirect,
            contains(
              '<link rel="canonical" href="../topics/cat1-topic.html" />',
            ),
          );
          expect(categoryRedirect, isNot(contains('&#47;')));
        },
      );

      test(
        'redirect stubs escape HTML attribute delimiters with '
        'rel-canonical-prefix',
        onPlatform: {'windows': Skip('Test does not work on Windows (#2446)')},
        () async {
          const prefix = 'https://example.com/docs';
          const categoryKey = 'x"><img src=x onerror=alert(1)>&foo';
          const escapedCategoryKey =
              'x&quot;&gt;&lt;img src=x onerror=alert(1)&gt;&amp;foo';
          var optionRoot = DartdocOptionRoot.fromOptionGenerators('dartdoc', [
            createDartdocOptions,
            createGeneratorOptions,
          ], packageMetaProvider);
          optionRoot.parseArguments(['--rel-canonical-prefix', prefix]);

          var defaultContext =
              DartdocGeneratorOptionContext.fromDefaultContextLocation(
                optionRoot,
                resourceProvider,
              );
          var options = DartdocGeneratorBackendOptions.fromContext(
            defaultContext,
          );
          var outputPath = projectRoot.getFolder('doc').path;
          var writer = DartdocFileWriter(outputPath, resourceProvider);
          var canonicalGenerator = Generator(
            HtmlGeneratorBackend(options, templates, writer, resourceProvider),
          );

          getConvertedFile('$projectPath/dartdoc_options.yaml')
              .writeAsStringSync('''
dartdoc:
  categories:
    '$categoryKey':
      markdown: one.md
      displayName: One
''');
          getConvertedFile('$projectPath/one.md').writeAsStringSync('# One');
          getConvertedFile('$projectPath/lib/a&reg;.dart').writeAsStringSync('''
/// {@category $categoryKey}
class A {}
''');
          var packageGraph = await utils.bootBasicPackage(
            projectPath,
            packageMetaProvider,
          );
          await canonicalGenerator.generate(packageGraph);

          var libraryRedirect = resourceProvider
              .getFile(
                pathContext.join(outputPath, 'a&reg;', 'a&reg;-library.html'),
              )
              .readAsStringSync();
          expect(
            libraryRedirect,
            contains('<link rel="canonical" href="$prefix/a&amp;reg;/" />'),
          );
          expect(
            libraryRedirect,
            contains(
              '<meta http-equiv="refresh" content="0; url=../a&amp;reg;/" />',
            ),
          );
          expect(
            libraryRedirect,
            contains('<a href="../a&amp;reg;/">New URL</a>'),
          );
          expect(libraryRedirect, isNot(contains('a&reg;')));
          expect(libraryRedirect, isNot(contains('&#47;')));

          var categoryRedirect = resourceProvider
              .getFile(pathContext.join(outputPath, 'topics', 'One-topic.html'))
              .readAsStringSync();
          expect(
            categoryRedirect,
            contains(
              '<link rel="canonical" href="$prefix/topics/$escapedCategoryKey-topic.html" />',
            ),
          );
          expect(
            categoryRedirect,
            contains(
              '<meta http-equiv="refresh" content="0; url=../topics/$escapedCategoryKey-topic.html" />',
            ),
          );
          expect(
            categoryRedirect,
            contains(
              '<a href="../topics/$escapedCategoryKey-topic.html">New URL</a>',
            ),
          );
          expect(categoryRedirect, isNot(contains('<img')));
          expect(categoryRedirect, isNot(contains('&#47;')));
        },
      );

      test(
        'redirect stubs escape HTML attribute delimiters without '
        'rel-canonical-prefix',
        onPlatform: {'windows': Skip('Test does not work on Windows (#2446)')},
        () async {
          const categoryKey = 'x"><img src=x onerror=alert(1)>&foo';
          const escapedCategoryKey =
              'x&quot;&gt;&lt;img src=x onerror=alert(1)&gt;&amp;foo';
          getConvertedFile('$projectPath/dartdoc_options.yaml')
              .writeAsStringSync('''
dartdoc:
  categories:
    '$categoryKey':
      markdown: one.md
      displayName: One
''');
          getConvertedFile('$projectPath/one.md').writeAsStringSync('# One');
          getConvertedFile('$projectPath/lib/a&reg;.dart').writeAsStringSync('''
/// {@category $categoryKey}
class A {}
''');
          var packageGraph = await utils.bootBasicPackage(
            projectPath,
            packageMetaProvider,
          );
          await generator.generate(packageGraph);

          var outputPath = projectRoot.getFolder('doc').path;
          var libraryRedirect = resourceProvider
              .getFile(
                pathContext.join(outputPath, 'a&reg;', 'a&reg;-library.html'),
              )
              .readAsStringSync();
          expect(
            libraryRedirect,
            contains('<link rel="canonical" href="../a&amp;reg;/" />'),
          );
          expect(
            libraryRedirect,
            contains(
              '<meta http-equiv="refresh" content="0; url=../a&amp;reg;/" />',
            ),
          );
          expect(
            libraryRedirect,
            contains('<a href="../a&amp;reg;/">New URL</a>'),
          );
          expect(libraryRedirect, isNot(contains('a&reg;')));
          expect(libraryRedirect, isNot(contains('&#47;')));

          var categoryRedirect = resourceProvider
              .getFile(pathContext.join(outputPath, 'topics', 'One-topic.html'))
              .readAsStringSync();
          expect(
            categoryRedirect,
            contains(
              '<link rel="canonical" href="../topics/$escapedCategoryKey-topic.html" />',
            ),
          );
          expect(
            categoryRedirect,
            contains(
              '<meta http-equiv="refresh" content="0; url=../topics/$escapedCategoryKey-topic.html" />',
            ),
          );
          expect(
            categoryRedirect,
            contains(
              '<a href="../topics/$escapedCategoryKey-topic.html">New URL</a>',
            ),
          );
          expect(categoryRedirect, isNot(contains('<img')));
          expect(categoryRedirect, isNot(contains('&#47;')));
        },
      );

      test(
        'search.html and __404error.html omit rel="canonical"',
        onPlatform: {'windows': Skip('Test does not work on Windows (#2446)')},
        () async {
          const prefix = 'https://example.com/docs';
          var optionRoot = DartdocOptionRoot.fromOptionGenerators('dartdoc', [
            createDartdocOptions,
            createGeneratorOptions,
          ], packageMetaProvider);
          optionRoot.parseArguments(['--rel-canonical-prefix', prefix]);

          var defaultContext =
              DartdocGeneratorOptionContext.fromDefaultContextLocation(
                optionRoot,
                resourceProvider,
              );
          var options = DartdocGeneratorBackendOptions.fromContext(
            defaultContext,
          );
          var outputPath = projectRoot.getFolder('doc').path;
          var writer = DartdocFileWriter(outputPath, resourceProvider);
          var canonicalGenerator = Generator(
            HtmlGeneratorBackend(options, templates, writer, resourceProvider),
          );

          getConvertedFile('$projectPath/lib/a.dart')
              .writeAsStringSync('library a;');
          var packageGraph = await utils.bootBasicPackage(
            projectPath,
            packageMetaProvider,
          );
          await canonicalGenerator.generate(packageGraph);

          var indexContent = resourceProvider
              .getFile(pathContext.join(outputPath, 'index.html'))
              .readAsStringSync();
          expect(
            indexContent,
            contains('<link rel="canonical" href="$prefix/">'),
          );

          var searchContent = resourceProvider
              .getFile(pathContext.join(outputPath, 'search.html'))
              .readAsStringSync();
          expect(searchContent, isNot(contains('rel="canonical"')));

          var errorContent = resourceProvider
              .getFile(pathContext.join(outputPath, '__404error.html'))
              .readAsStringSync();
          expect(errorContent, isNot(contains('rel="canonical"')));
        },
      );
    },
  );
}

const Matcher doesExist = _DoesExist();

class _DoesExist extends Matcher {
  const _DoesExist();

  @override
  bool matches(Object? item, Map<Object?, Object?> matchState) =>
      (item as Resource).exists;

  @override
  Description describe(Description description) => description.add('exists');

  @override
  Description describeMismatch(
    Object? item,
    Description mismatchDescription,
    Map<Object?, Object?> matchState,
    bool verbose,
  ) {
    if (item is! File && item is! Folder) {
      return mismatchDescription
          .addDescriptionOf(item)
          .add('is not a file or directory');
    } else {
      return mismatchDescription.add(' does not exist');
    }
  }
}

// Copyright (c) 2022, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

import 'package:args/args.dart';
import 'package:dartdoc/src/dartdoc_options.dart';
import 'package:dartdoc/src/failure.dart';
import 'package:path/path.dart' as path;
import 'package:test/test.dart';

import 'dartdoc_test_base.dart';
import 'src/test_descriptor_utils.dart' as d;
import 'src/utils.dart';

void main() {
  group('OptionsTest', () {
    late _OptionsTest testBase;

    setUp(() async {
      testBase = _OptionsTest();
      await testBase.setUp();
    });

    test('test_faviconOption_copiesFaviconFile', () async {
      await testBase.createPackage(
        dartdocOptions: '''
dartdoc:
  favicon: anicon.png
''',
        libFiles: [d.file('lib.dart', '')],
        files: [d.file('anicon.png', 'Just plain text')],
      );
      await testBase
          .buildDartdoc(additionalArguments: ['--auto-include-dependencies'])
          .generateDocs();

      final faviconContent = testBase.resourceProvider
          .getFile(
            path.joinAll([
              testBase.packagePath,
              'doc',
              'static-assets',
              'favicon.png',
            ]),
          )
          .readAsStringSync();
      expect(faviconContent, contains('Just plain text'));
    });

    test('test_headerOption_addsContentToIndexFile', () async {
      await testBase.createPackage(
        dartdocOptions: '''
dartdoc:
  header: ['extras/header.html']
''',
        libFiles: [d.file('lib.dart', '')],
        files: [
          d.dir('extras', [d.file('header.html', '<em>Header</em> things.')]),
        ],
      );
      await testBase.buildDartdoc().generateDocs();

      final indexContent = testBase.resourceProvider
          .getFile(path.joinAll([testBase.packagePath, 'doc', 'index.html']))
          .readAsStringSync();
      expect(indexContent, contains('<em>Header</em> things.'));
    });

    test('test_footerOption_addsContentToIndexFile', () async {
      await testBase.createPackage(
        dartdocOptions: '''
dartdoc:
  footer: ['extras/footer.html']
''',
        libFiles: [d.file('lib.dart', '')],
        files: [
          d.dir('extras', [d.file('footer.html', '<em>Footer</em> things.')]),
        ],
      );
      await testBase.buildDartdoc().generateDocs();

      final indexContent = testBase.resourceProvider
          .getFile(path.joinAll([testBase.packagePath, 'doc', 'index.html']))
          .readAsStringSync();
      expect(indexContent, contains('<em>Footer</em> things.'));
    });

    test('test_footerTextOption_addsTextToIndexFile', () async {
      await testBase.createPackage(
        dartdocOptions: '''
dartdoc:
  footerText: ['extras/footer.txt']
''',
        libFiles: [d.file('lib.dart', '')],
        files: [
          d.dir('extras', [d.file('footer.txt', 'Just footer text')]),
        ],
      );
      await testBase.buildDartdoc().generateDocs();

      final indexContent = testBase.resourceProvider
          .getFile(path.joinAll([testBase.packagePath, 'doc', 'index.html']))
          .readAsStringSync();
      expect(indexContent, contains('Just footer text'));
    });

    test('test_excludeFooterVersionOption_doesNotDisplayVersion', () async {
      await testBase.createPackage(
        dartdocOptions: '''
dartdoc:
  excludeFooterVersion: true
''',
        libFiles: [d.file('lib.dart', '')],
        files: [
          d.dir('extras', [d.file('footer.txt', 'Just footer text')]),
        ],
      );
      await testBase.buildDartdoc().generateDocs();

      final indexContent = testBase.resourceProvider
          .getFile(path.joinAll([testBase.packagePath, 'doc', 'index.html']))
          .readAsStringSync();
      final footerRegex = RegExp(
        r'<footer>(.*\s*?\n?)+?</footer>',
        multiLine: true,
      );
      // Get footer, and check for version number.
      final match = footerRegex.firstMatch(indexContent);
      if (match == null) {
        fail('Could not find footer tag in "$indexContent"');
      }
      final version = RegExp(r'(\d+\.)?(\d+\.)?(\*|\d+)');
      expect(version.hasMatch(match.group(0)!), false, reason: indexContent);
    });

    test('test_includeOption_canBeSpecifiedInOptionsFile', () async {
      await testBase.createPackage(
        dartdocOptions: '''
dartdoc:
  include: ["library_1", "library_2"]
''',
        libFiles: [
          d.file('library_1.dart', '''
library library_1;
class Foo {}
'''),
          d.file('library_2.dart', '''
library library_2;
class Bar {}
'''),
          d.file('library_3.dart', '''
library library_3;
class Baz {}
'''),
        ],
      );
      final packageGraph = await bootBasicPackage(
        testBase.packagePath,
        testBase.packageMetaProvider,
      );
      expect(
        packageGraph.localPublicLibraries.map((l) => l.name),
        orderedEquals(['library_1', 'library_2']),
      );
    });

    test('test_includeOption_referringToNotIncluded', () async {
      await testBase.createPackage(
        pubspec: '''
name: options
version: 0.0.1
environment:
  sdk: '>=3.4.0 <4.0.0'
dependencies:
  http:
    path: vendor/http
''',
        dartdocOptions: '''
dartdoc:
  include: ["library_1"]
''',
        libFiles: [
          d.file('library_1.dart', '''
library library_1;
import 'package:http/http.dart' as http;
class Foo {
  http.Client? client;
}
'''),
        ],
        files: [
          d.dir('vendor', [
            d.dir('http', [
              d.dir('lib', [d.file('http.dart', 'class Client {}')]),
            ]),
          ]),
        ],
      );
      final packageGraph = await bootBasicPackage(
        testBase.packagePath,
        testBase.packageMetaProvider,
      );
      expect(
        packageGraph.localPublicLibraries.map((l) => l.name),
        orderedEquals(['library_1']),
      );
      final foo = packageGraph.localPackages.first.libraries.first.classes
          .named('Foo');
      // The name is linked because it's from a public package.
      expect(
        foo.declaredFields.first.modelType.linkedName,
        '<a href="%%__HTMLBASE_dartdoc_internal__%%package-http_http/Client-class.html">Client</a>?',
      );
    });

    test('test_includeCommandLineOption_overridesOptionsFileOption', () async {
      await testBase.createPackage(
        dartdocOptions: '''
dartdoc:
  include: ["library_1", "library_2"]
''',
        libFiles: [
          d.file('library_1.dart', '''
library library_1;
class Foo {}
'''),
          d.file('library_2.dart', '''
library library_2;
class Bar {}
'''),
          d.file('library_3.dart', '''
library library_3;
class Baz {}
'''),
        ],
      );
      final packageGraph = await bootBasicPackage(
        testBase.packagePath,
        testBase.packageMetaProvider,
        additionalArguments: ['--include', 'library_3'],
      );
      expect(
        packageGraph.localPublicLibraries.map((l) => l.name),
        orderedEquals(['library_3']),
      );
    });

    test('test_excludeCommandLineOption_overridesOptionsFileOption', () async {
      await testBase.createPackage(
        dartdocOptions: '''
dartdoc:
  include: ["library_1", "library_2"]
''',
        libFiles: [
          d.file('library_1.dart', '''
library library_1;
class Foo {}
'''),
          d.file('library_2.dart', '''
library library_2;
class Bar {}
'''),
        ],
      );
      final packageGraph = await bootBasicPackage(
        testBase.packagePath,
        testBase.packageMetaProvider,
        additionalArguments: ['--exclude', 'library_1'],
      );
      expect(
        packageGraph.localPublicLibraries.map((l) => l.name),
        orderedEquals(['library_2']),
      );
    });

    test(
      'test_showUndocumentedCategoriesOption_showsUndocumentedCategories',
      () async {
        await testBase.createPackage(
          dartdocOptions: '''
dartdoc:
  showUndocumentedCategories: true
''',
          libFiles: [
            d.file('lib.dart', '''
/// {@category SomethingUndocumented}
class Foo {}
'''),
          ],
        );
        final packageGraph = await bootBasicPackage(
          testBase.packagePath,
          testBase.packageMetaProvider,
        );
        final classFoo = packageGraph
            .localPackages
            .first
            .libraries
            .first
            .classes
            .named('Foo');
        expect(classFoo.displayedCategories, isNotEmpty);
      },
    );

    test('test_categoryOrderOption_ordersCategories', () async {
      await testBase.createPackage(
        dartdocOptions: '''
dartdoc:
  categories:
    One:
      markdown: one.md
    Two:
      markdown: two.md
    Three:
      markdown: three.md
  categoryOrder: ["Three", "One", "Two"]
''',
        libFiles: [
          d.file('lib.dart', '''
library 'lib1';

/// {@category One}
class C1 {}

/// {@category Two}
class C2 {}

/// {@category Three}
class C3 {}
'''),
        ],
        files: [
          d.file('one.md', ''),
          d.file('two.md', ''),
          d.file('three.md', ''),
        ],
      );
      final packageGraph = await bootBasicPackage(
        testBase.packagePath,
        testBase.packageMetaProvider,
      );
      final package = packageGraph.packages.firstWhere(
        (element) => element.name == _OptionsTest.packageName,
      );
      expect(
        package.documentedCategoriesSorted.map((c) => c.name),
        equals(['Three', 'One', 'Two']),
      );
    });

    test(
      'test_categoriesNotIncludedInCategoryOrder_areOrderedAtTheEnd',
      () async {
        await testBase.createPackage(
          dartdocOptions: '''
dartdoc:
  categories:
    Three:
      markdown: three.md
    One:
      markdown: one.md
    Two:
      markdown: two.md
    Four:
      markdown: four.md
  categoryOrder: ["Two", "One"]
''',
          libFiles: [
            d.file('lib.dart', '''
library 'lib1';

/// {@category Three}
class C3 {}

/// {@category One}
class C1 {}

/// {@category Two}
class C2 {}

/// {@category Four}
class C4 {}
'''),
          ],
          files: [
            d.file('one.md', ''),
            d.file('two.md', ''),
            d.file('three.md', ''),
            d.file('four.md', ''),
          ],
        );
        final packageGraph = await bootBasicPackage(
          testBase.packagePath,
          testBase.packageMetaProvider,
        );
        final package = packageGraph.packages.firstWhere(
          (element) => element.name == _OptionsTest.packageName,
        );
        expect(
          package.documentedCategoriesSorted.map((c) => c.name),
          equals(['Two', 'One', 'Four', 'Three']),
        );
      },
    );

    test('test_categoriesAreOnlyTrackedWhenUsed', () async {
      await testBase.createPackage(
        dartdocOptions: '''
dartdoc:
  categories:
    One:
      markdown: one.md
    Two:
      markdown: two.md
''',
        libFiles: [
          d.file('lib.dart', '''
library 'lib1';

/// {@category One}
class C1 {}
'''),
        ],
        files: [d.file('one.md', ''), d.file('two.md', '')],
      );
      final packageGraph = await bootBasicPackage(
        testBase.packagePath,
        testBase.packageMetaProvider,
      );
      final package = packageGraph.packages.firstWhere(
        (element) => element.name == _OptionsTest.packageName,
      );
      expect(
        package.documentedCategoriesSorted.map((c) => c.name),
        equals(['One']),
      );
    });

    test('test_emptyPackage', () async {
      await testBase.createPackage();
      await testBase.buildDartdoc().generateDocs();

      expect(testBase.outBuffer, isEmpty);
      expect(
        testBase.errBuffer.toString(),
        matches('warning: package:test_package has no documentable libraries'),
      );
    });

    test('test_helpOption_resultsInPrintedHelp', () async {
      expect(
        () => parseOptions(testBase.packageMetaProvider, ['--help']),
        prints(
          allOf(
            contains('Generate HTML documentation for Dart libraries.'),
            matches(
              RegExp(r'^-h, --help[ ]+Show command help\.', multiLine: true),
            ),
          ),
        ),
      );
    });

    test('test_quietOption_resultsInNoProgressOrOtherLogging', () async {
      await testBase.createPackage(
        libFiles: [
          d.file('library_1.dart', '''
library library_1;
class Foo {}
'''),
        ],
      );
      final dartdoc = testBase.buildDartdoc(additionalArguments: ['--quiet']);
      await dartdoc.generateDocs();

      // With the `--quiet` option, nothing should be printed to stdout, and only
      // warnings should be printed to stderr.
      expect(testBase.outBuffer, isEmpty);
      expect(
        testBase.errBuffer.toString(),
        matches(
          RegExp(r'''
  warning: library_1 has no library level documentation comments
    from library_1: \(.*lib/library_1.dart:1:1\)
Found 1 warning and 0 errors.
'''),
        ),
      );
    });

    test(
      'test_noGenerateDocsOption_resultsInNoLoggingAndNoGeneratedDocs',
      () async {
        await testBase.createPackage(
          libFiles: [
            d.file('library_1.dart', '''
library library_1;
class Foo {}
'''),
          ],
        );
        final dartdoc = testBase.buildDartdoc(
          additionalArguments: ['--no-generate-docs'],
        );
        await dartdoc.generateDocs();

        // With the `--no-generate-docs` option, nothing should be printed to
        // stdout, and only warnings should be printed to stderr.
        expect(testBase.outBuffer, isEmpty);
        expect(
          testBase.errBuffer.toString(),
          matches(
            RegExp(r'''
  warning: library_1 has no library level documentation comments
    from library_1: \(.*lib/library_1.dart:1:1\)
Found 1 warning and 0 errors.
'''),
          ),
        );

        final outputDirectory = testBase.resourceProvider.getFolder(
          path.join(testBase.packagePath, 'doc', 'api'),
        );
        expect(outputDirectory.exists, isFalse);
      },
    );

    test('test_jsonOption_resultsInJsonOutput', () async {
      await testBase.createPackage(
        libFiles: [
          d.file('library_1.dart', '''
library library_1;
class Foo {}
'''),
        ],
      );
      await writeDartdocResources(testBase.resourceProvider);
      final dartdoc = testBase.buildDartdoc(useJson: true);
      await dartdoc.generateDocs();

      expect(
        testBase.outBuffer.toString().split('\n'),
        contains(
          '{"level":"WARNING","message":"Found 1 warning and 0 errors."}',
        ),
      );
      expect(testBase.errBuffer, isEmpty);
    });

    test('test_nonExistentOption_resultsInFatalError', () async {
      expect(
        () => generatorContextFromArgv([
          '--nonexistent',
        ], testBase.packageMetaProvider),
        throwsA(
          isA<ArgParserException>().having(
            (e) => e.toString(),
            'toString',
            contains('Could not find an option named'),
          ),
        ),
      );
    });

    test('test_nonExistentInputPath_resultsInFatalError', () async {
      expect(
        () => generatorContextFromArgv([
          '--input',
          'non-existent',
        ], testBase.packageMetaProvider),
        throwsA(
          isA<DartdocFileMissing>().having(
            (e) => e.message,
            'message',
            contains(
              'Argument --input, set to non-existent, resolves to missing path:',
            ),
          ),
        ),
      );
    });

    test('test_limitFilesCreated_maxFileCountIsReached', () async {
      await testBase.createPackage(
        libFiles: [
          d.file('library_1.dart', '''
library library_1;
class Foo {
  void x() {}
  void y() {}
}
'''),
        ],
      );
      final dartdoc = testBase.buildDartdoc(
        additionalArguments: ['--max-file-count', '2'],
      );
      await expectLater(
        dartdoc.generateDocs,
        throwsA(
          const TypeMatcher<DartdocFailure>().having(
            (f) => f.message,
            'message',
            startsWith('Maximum file count reached: '),
          ),
        ),
      );
    });

    test('test_limitFilesCreated_maxFileCountIsNotReached', () async {
      await testBase.createPackage(
        libFiles: [
          d.file('library_1.dart', '''
library library_1;
class Foo {
  void x() {}
  void y() {}
}
'''),
        ],
      );
      final dartdoc = testBase.buildDartdoc(
        additionalArguments: ['--max-file-count', '2000'],
      );
      await dartdoc.generateDocs();
    });

    test('test_limitFilesCreated_maxTotalSizeIsReached', () async {
      await testBase.createPackage(
        libFiles: [
          d.file('library_1.dart', '''
library library_1;
class Foo {
  void x() {}
  void y() {}
}
'''),
        ],
      );
      final dartdoc = testBase.buildDartdoc(
        additionalArguments: ['--max-total-size', '15000'],
      );
      await expectLater(
        dartdoc.generateDocs,
        throwsA(
          const TypeMatcher<DartdocFailure>().having(
            (f) => f.message,
            'message',
            startsWith('Maximum total size reached: '),
          ),
        ),
      );
    });

    test('test_limitFilesCreated_maxTotalSizeIsNotReached', () async {
      await testBase.createPackage(
        libFiles: [
          d.file('library_1.dart', '''
library library_1;
class Foo {
  void x() {}
  void y() {}
}
'''),
        ],
      );
      final dartdoc = testBase.buildDartdoc(
        additionalArguments: ['--max-total-size', '15000000'],
      );
      await dartdoc.generateDocs();
    });

    test('test_versionOption_resultsInPrintedVersion', () async {
      expect(
        () => parseOptions(testBase.packageMetaProvider, ['--version']),
        prints(matches(r'dartdoc version: \d+.\d+.\d+')),
      );
    });
  });
}

class _OptionsTest extends DartdocTestBase {
  _OptionsTest() : super(libraryName: 'options');

  static const packageName = 'test_package';

  Future<void> createPackage({
    String? pubspec,
    String? dartdocOptions,
    List<d.Descriptor> libFiles = const [],
    List<d.Descriptor> files = const [],
  }) async {
    packagePath = await d.createPackage(
      packageName,
      pubspec: pubspec,
      dartdocOptions: dartdocOptions,
      libFiles: libFiles,
      files: files,
      resourceProvider: resourceProvider,
    );
    await writeDartdocResources(resourceProvider);
  }
}

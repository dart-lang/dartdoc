// Copyright (c) 2020, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

import 'package:analyzer/file_system/file_system.dart';
import 'package:analyzer/file_system/memory_file_system.dart';
import 'package:dartdoc/src/dartdoc_options.dart';
import 'package:dartdoc/src/model/class.dart';
import 'package:dartdoc/src/model/documentable.dart';
import 'package:dartdoc/src/model/kind.dart';
import 'package:dartdoc/src/package_meta.dart';
import 'package:test/test.dart';

import 'dartdoc_test_base.dart';
import 'src/test_descriptor_utils.dart' as d;
import 'src/utils.dart' as utils;

void main() {
  group('PackagesTest', () {
    late DartdocTestBase testBase;

    setUp(() async {
      testBase = DartdocTestBase(libraryName: 'lib');
      await testBase.setUp();
    });

    test('test_exportedElements', () async {
      var graph = await testBase.bootPackageFromFiles([
        d.dir('lib', [
          d.file('lib.dart', "export 'src/impl.dart';"),
          d.dir('src', [d.file('impl.dart', 'class C {}')]),
        ]),
      ]);
      var library = graph.libraries.named('lib');
      expect(library.classes.single.name, 'C');
    });

    test('test_exportedElements_indirectlyExported', () async {
      var graph = await testBase.bootPackageFromFiles([
        d.dir('lib', [
          d.file('lib.dart', "export 'src/impl.dart';"),
          d.dir('src', [
            d.file('impl.dart', "export 'impl2.dart';"),
            d.file('impl2.dart', 'class C {}'),
          ]),
        ]),
      ]);
      var library = graph.libraries.named('lib');
      expect(library.classes.single.name, 'C');
    });

    test('test_exportedElements_fromPart', () async {
      var graph = await testBase.bootPackageFromFiles([
        d.dir('lib', [
          d.file('lib.dart', "part 'part.dart';"),
          d.file('part.dart', '''
part of 'lib.dart';
export 'src/impl.dart';
'''),
          d.dir('src', [d.file('impl.dart', 'class C {}')]),
        ]),
      ]);
      var library = graph.libraries.named('lib');
      expect(library.qualifiedName, 'lib');
      expect(library.classes, isNotEmpty);
      expect(
        library.classes.single,
        isA<Class>().having((c) => c.name, 'name', 'C'),
      );
    });

    test('test_exportedElements_fromPartOfPart', () async {
      var graph = await testBase.bootPackageFromFiles([
        d.dir('lib', [
          d.file('lib.dart', "part 'part1.dart';"),
          d.file('part1.dart', '''
part of 'lib.dart';
part 'part2.dart';
'''),
          d.file('part2.dart', '''
part of 'part1.dart';
export 'src/impl.dart';
'''),
          d.dir('src', [d.file('impl.dart', 'class C {}')]),
        ]),
      ]);
      var library = graph.libraries.named('lib');
      expect(library.qualifiedName, 'lib');
      expect(library.classes, isNotEmpty);
      expect(
        library.classes.single,
        isA<Class>().having((c) => c.name, 'name', 'C'),
      );
    });
  });

  group(
    'tests',
    onPlatform: {'windows': Skip('Test does not work on Windows (#2446)')},
    () {
      late MemoryResourceProvider resourceProvider;
      late PackageMetaProvider packageMetaProvider;
      late DartdocOptionSet optionSet;
      late Folder sdkFolder;

      late Folder projectRoot;
      late String projectPath;
      var packageName = 'my_package';

      void writeToJoinedPath(List<String> pathSegments, String content) {
        var file = pathSegments.removeAt(pathSegments.length - 1);
        var directory = projectRoot;
        for (var d in pathSegments) {
          directory = directory.getFolder(d);
        }
        directory.getFile(file).writeAsStringSync(content);
      }

      setUp(() async {
        packageMetaProvider = utils.testPackageMetaProvider;
        resourceProvider =
            packageMetaProvider.resourceProvider as MemoryResourceProvider;
        sdkFolder = packageMetaProvider.defaultSdkDir;

        optionSet = DartdocOptionRoot.fromOptionGenerators('dartdoc', [
          createDartdocOptions,
        ], packageMetaProvider);
      });

      tearDown(clearPackageMetaCache);

      group('typical package', () {
        setUp(() {
          optionSet.parseArguments([]);
          projectRoot = utils.writePackage(packageName, resourceProvider);
          projectPath = projectRoot.path;
          projectRoot.getFolder('lib').getFile('a.dart').writeAsStringSync('''
/// Documentation comment.
int x;
''');
        });

        test('with no deps has 2 local packages, including SDK', () async {
          var packageGraph = await utils.bootBasicPackage(
            projectPath,
            packageMetaProvider,
            additionalArguments: [
              '--auto-include-dependencies',
              '--no-link-to-remote',
            ],
          );

          var localPackages = packageGraph.localPackages;
          expect(localPackages, hasLength(2));
          expect(localPackages[0].name, equals(packageName));
          expect(localPackages[1].name, equals('Dart'));
        });

        test('with no deps has 1 local package, excluding SDK', () async {
          var packageGraph = await utils.bootBasicPackage(
            projectPath,
            packageMetaProvider,
            additionalArguments: ['--no-link-to-remote'],
          );

          var localPackages = packageGraph.localPackages;
          expect(localPackages, hasLength(1));
          expect(localPackages[0].name, equals(packageName));
        });

        test('has proper name and kind', () async {
          var packageGraph = await utils.bootBasicPackage(
            projectPath,
            packageMetaProvider,
          );

          var package = packageGraph.defaultPackage;
          expect(package.name, equals('my_package'));
          expect(package.kind, equals(Kind.package));
        });

        test('has public libraries', () async {
          var packageGraph = await utils.bootBasicPackage(
            projectPath,
            packageMetaProvider,
          );

          expect(packageGraph.localPublicLibraries, hasLength(1));
          var library = packageGraph.libraries.named('a');
          expect(library.isDocumented, true);
        });

        test('has private libraries', () async {
          var packageGraph = await utils.bootBasicPackage(
            projectPath,
            packageMetaProvider,
          );
          var interceptorsLib = packageGraph.libraries.named('dart:_internal');

          expect(interceptorsLib.isPublic, isFalse);
        });

        test('has a homepage', () async {
          var packageGraph = await utils.bootBasicPackage(
            projectPath,
            packageMetaProvider,
          );

          expect(packageGraph.defaultPackage.hasHomepage, isTrue);
          expect(
            packageGraph.defaultPackage.homepage,
            equals('https://github.com/dart-lang'),
          );
        });

        test('has anonymous libraries', () async {
          writeToJoinedPath(
            ['lib', 'b.dart'],
            '''
/// Documentation comment.
int x;
''',
          );
          var packageGraph = await utils.bootBasicPackage(
            projectPath,
            packageMetaProvider,
          );
          expect(
            packageGraph.libraries.where((lib) => lib.name == 'b'),
            hasLength(1),
          );
        });

        test('has documentation via Markdown README', () async {
          writeToJoinedPath(['README.md'], 'Readme text.');
          var packageGraph = await utils.bootBasicPackage(
            projectPath,
            packageMetaProvider,
          );
          expect(
            packageGraph.defaultPackage.packageMeta.getReadmeContents(),
            isNotNull,
          );
          expect(packageGraph.defaultPackage.hasDocumentation, true);
        });

        test('has documentation via text README', () async {
          writeToJoinedPath(['README'], 'Readme text.');
          var packageGraph = await utils.bootBasicPackage(
            projectPath,
            packageMetaProvider,
          );
          expect(
            packageGraph.defaultPackage.packageMeta.getReadmeContents(),
            isNotNull,
          );
          expect(packageGraph.defaultPackage.hasDocumentation, true);
        });

        test('has documentation content', () async {
          writeToJoinedPath(['README.md'], 'Readme text.');
          var packageGraph = await utils.bootBasicPackage(
            projectPath,
            packageMetaProvider,
          );
          expect(
            packageGraph.defaultPackage.documentation,
            equals('Readme text.'),
          );
        });

        test('has documentation content rendered as HTML', () async {
          writeToJoinedPath(['README.md'], 'Readme text.');
          var packageGraph = await utils.bootBasicPackage(
            projectPath,
            packageMetaProvider,
          );
          expect(
            packageGraph.defaultPackage.documentationAsHtml,
            equals('<p>Readme text.</p>'),
          );
        });
      });

      test('documents single explicitly included library', () async {
        optionSet.parseArguments([]);
        projectRoot = utils.writePackage(packageName, resourceProvider);
        projectPath = projectRoot.path;
        writeToJoinedPath(
          ['lib', 'foo.dart'],
          '''
/// Documentation comment.
library foo;
''',
        );
        writeToJoinedPath(
          ['lib', 'bar.dart'],
          '''
/// Documentation comment.
library bar;
''',
        );
        var packageGraph = await utils.bootBasicPackage(
          projectPath,
          packageMetaProvider,
          additionalArguments: ['--include', 'foo'],
        );

        expect(packageGraph.localPublicLibraries, hasLength(1));
        expect(packageGraph.localPublicLibraries.single.name, equals('foo'));
      });

      test('documents multiple explicitly included libraries', () async {
        optionSet.parseArguments(['--include', 'foo', '--include', 'bar']);
        projectRoot = utils.writePackage(packageName, resourceProvider);
        projectPath = projectRoot.path;
        writeToJoinedPath(
          ['lib', 'foo.dart'],
          '''
/// Documentation comment.
library foo;
''',
        );
        writeToJoinedPath(
          ['lib', 'bar.dart'],
          '''
/// Documentation comment.
library bar;
''',
        );
        writeToJoinedPath(
          ['lib', 'baz.dart'],
          '''
/// Documentation comment.
library baz;
''',
        );
        var packageGraph = await utils.bootBasicPackage(
          projectPath,
          packageMetaProvider,
          additionalArguments: ['--include', 'foo', '--include', 'bar'],
        );

        var documentedLibraries = packageGraph.localPublicLibraries;
        expect(documentedLibraries, hasLength(2));
        expect(
          documentedLibraries.map((e) => e.name),
          containsAll(['foo', 'bar']),
        );
        expect(documentedLibraries.map((e) => e.name), contains('bar'));
      });

      test('excludes single explicitly excluded library', () async {
        optionSet.parseArguments([]);
        projectRoot = utils.writePackage(packageName, resourceProvider);
        projectPath = projectRoot.path;
        writeToJoinedPath(
          ['lib', 'foo.dart'],
          '''
/// Documentation comment.
library foo;
''',
        );
        writeToJoinedPath(
          ['lib', 'bar.dart'],
          '''
/// Documentation comment.
library bar;
''',
        );
        var packageGraph = await utils.bootBasicPackage(
          projectPath,
          packageMetaProvider,
          additionalArguments: ['--exclude', 'foo'],
        );

        expect(packageGraph.localPublicLibraries, hasLength(1));
        expect(packageGraph.localPublicLibraries.single.name, equals('bar'));
      });

      group('using --link-to-remote', () {
        late Folder packageOneRoot;
        late Folder packageTwoRoot;

        setUp(() {
          optionSet.parseArguments(['--link-to-remote']);
          packageOneRoot = utils.writePackage('one', resourceProvider);
          packageOneRoot.getFolder('lib').getFile('one.dart').writeAsStringSync(
            '''
/// Documentation comment.
library one;

class One {}
int topLevelVariable = 0;
typedef MyTypedef = void Function();
''',
          );
          packageOneRoot.getFolder('bin').create();
          packageOneRoot
              .getFolder('bin')
              .getFile('script.dart')
              .writeAsStringSync('''
/// Documentation comment.
library script;

class Script {}
''');

          packageTwoRoot = utils.writePackage(
            'two',
            resourceProvider,
            dependencies: {'one': packageOneRoot.path},
          );
          packageTwoRoot.getFolder('lib').getFile('two.dart').writeAsStringSync(
            '''
/// Documentation comment.
library two;
import 'package:one/one.dart';

class Two extends One {}
''',
          );
        });

        test(
          'includes remote elements when linkTo -> url is specified',
          () async {
            packageOneRoot.getFile('dartdoc_options.yaml').writeAsStringSync('''
dartdoc:
  linkTo:
    url: 'https://mypub.topdomain/%n%/%v%'
''');
            var packageGraph = await utils.bootBasicPackage(
              packageTwoRoot.path,
              packageMetaProvider,
              additionalArguments: ['--link-to-remote'],
            );

            expect(packageGraph.packages, hasLength(3));
            var packageOne = packageGraph.packages.singleWhere(
              (p) => p.name == 'one',
            );
            // TODO(srawlins): Why is there more than one?
            var libraryOne = packageOne.allLibraries.lastWhere(
              (l) => l.name == 'one',
            );
            var classOne = libraryOne.classes.named('One');
            expect(packageOne.documentedWhere, equals(DocumentLocation.remote));
            expect(
              classOne.href,
              equals('https://mypub.topdomain/one/0.0.1/one/One-class.html'),
            );
          },
        );

        test('includes remote elements for re-exported symbols', () async {
          packageOneRoot.getFile('dartdoc_options.yaml').writeAsStringSync('''
dartdoc:
  linkTo:
    url: 'https://mypub.topdomain/%n%/%v%'
''');
          packageTwoRoot.getFolder('lib').getFile('two.dart').writeAsStringSync(
            '''
/// Documentation comment.
library two;
export 'package:one/one.dart';

class Two extends One {}
''',
          );
          var packageGraph = await utils.bootBasicPackage(
            packageTwoRoot.path,
            packageMetaProvider,
            additionalArguments: ['--link-to-remote'],
          );

          var packageTwo = packageGraph.defaultPackage;
          var libraryTwo = packageTwo.allLibraries.lastWhere(
            (l) => l.name == 'two',
          );

          var topLevelVar = libraryTwo.properties.named('topLevelVariable');
          expect(
            topLevelVar.href,
            equals(
              'https://mypub.topdomain/one/0.0.1/one/topLevelVariable.html',
            ),
          );

          var myTypedef = libraryTwo.typedefs.named('MyTypedef');
          expect(
            myTypedef.href,
            equals('https://mypub.topdomain/one/0.0.1/one/MyTypedef.html'),
          );

          var oneClass = libraryTwo.classes.named('One');
          expect(
            oneClass.href,
            equals('https://mypub.topdomain/one/0.0.1/one/One-class.html'),
          );
        });

        test('does not include remote elements when linkTo -> url is not specified', () async {
          var packageGraph = await utils.bootBasicPackage(
            packageTwoRoot.path,
            packageMetaProvider,
            additionalArguments: ['--link-to-remote'],
          );

          expect(packageGraph.packages, hasLength(3));
          var packageOne = packageGraph.packages.singleWhere(
            (p) => p.name == 'one',
          );
          expect(packageOne.documentedWhere, equals(DocumentLocation.missing));
        });
      });

      group('SDK package', () {
        setUp(() {
          optionSet.parseArguments([]);
        });

        test('has proper name and kind', () async {
          var packageGraph = await utils.bootBasicPackage(
            sdkFolder.path,
            packageMetaProvider,
            additionalArguments: [
              '--input',
              packageMetaProvider.defaultSdkDir.path,
            ],
          );

          var sdkPackage = packageGraph.defaultPackage;
          expect(sdkPackage.name, equals('Dart'));
          expect(sdkPackage.kind, equals(Kind.sdk));
        });

        test('has a homepage', () async {
          var packageGraph = await utils.bootBasicPackage(
            sdkFolder.path,
            packageMetaProvider,
            additionalArguments: [
              '--input',
              packageMetaProvider.defaultSdkDir.path,
            ],
          );

          var sdkPackage = packageGraph.defaultPackage;
          expect(sdkPackage.hasHomepage, isTrue);
          expect(
            sdkPackage.homepage,
            equals('https://github.com/dart-lang/sdk'),
          );
        });

        test('has a version', () async {
          var packageGraph = await utils.bootBasicPackage(
            sdkFolder.path,
            packageMetaProvider,
            additionalArguments: [
              '--input',
              packageMetaProvider.defaultSdkDir.path,
            ],
          );

          var sdkPackage = packageGraph.defaultPackage;
          expect(sdkPackage.version, isNotNull);
        });

        test('has a description', () async {
          var packageGraph = await utils.bootBasicPackage(
            sdkFolder.path,
            packageMetaProvider,
            additionalArguments: [
              '--input',
              packageMetaProvider.defaultSdkDir.path,
            ],
          );

          var sdkPackage = packageGraph.defaultPackage;
          expect(sdkPackage.documentation, startsWith('Welcome'));
        });
      });

      group('using default options', () {
        setUp(() {
          optionSet.parseArguments([]);
        });

        test('package with no version has a default version', () async {
          projectRoot = utils.writePackage(
            packageName,
            resourceProvider,
            pubspecContent:
                '''
name: $packageName
''',
          );
          projectPath = projectRoot.path;
          var packageGraph = await utils.bootBasicPackage(
            projectPath,
            packageMetaProvider,
          );

          expect(packageGraph.defaultPackage.version, equals('0.0.0-unknown'));
        });

        test('package with no doc comments has no docs', () async {
          projectRoot = utils.writePackage(packageName, resourceProvider);
          projectPath = projectRoot.path;
          writeToJoinedPath(
            ['lib', 'a.dart'],
            '''
// No documentation comment.
int x;
''',
          );
          var packageGraph = await utils.bootBasicPackage(
            projectPath,
            packageMetaProvider,
          );

          expect(packageGraph.defaultPackage.hasDocumentation, isFalse);
          expect(
            packageGraph.defaultPackage.packageMeta.getReadmeContents(),
            isNull,
          );
          expect(packageGraph.defaultPackage.documentation, isNull);
        });

        test(
          'package with no homepage in the pubspec has no homepage',
          () async {
            projectRoot = utils.writePackage(
              packageName,
              resourceProvider,
              pubspecContent:
                  '''
name: $packageName
version: 0.0.1
''',
            );
            projectPath = projectRoot.path;
            writeToJoinedPath(
              ['lib', 'a.dart'],
              '''
/// Documentation comment.
int x;
''',
            );
            var packageGraph = await utils.bootBasicPackage(
              projectPath,
              packageMetaProvider,
            );

            expect(packageGraph.defaultPackage.hasHomepage, isFalse);
          },
        );

        test('package with no doc comments has no categories', () async {
          projectRoot = utils.writePackage(packageName, resourceProvider);
          projectPath = projectRoot.path;
          writeToJoinedPath(
            ['lib', 'a.dart'],
            '''
// No documentation comment.
int x;
''',
          );
          var packageGraph = await utils.bootBasicPackage(
            projectPath,
            packageMetaProvider,
          );

          expect(packageGraph.localPackages.first.hasCategories, isFalse);
          expect(packageGraph.localPackages.first.categories, isEmpty);
        });
      });

      group('ordering', () {
        late Folder defaultRoot;

        Folder bootBasicPackages(List<String> names) {
          var dependencies = {for (var name in names) name: '../../$name'};
          var defaultPackageRoot = utils.writePackage(
            'default',
            resourceProvider,
            dependencies: dependencies,
          );

          for (var name in names) {
            var root = utils.writePackage(name, resourceProvider);
            root
                .getFolder('lib')
                .getFile('$name.dart')
                .writeAsStringSync('var a = 1;');
            defaultPackageRoot
                .getFolder('lib')
                .getFile('$name.dart')
                .writeAsStringSync('''
import 'package:$name/$name.dart';
var b = a;
''');
          }

          return defaultPackageRoot;
        }

        test(
          'default package precedes SDK which precedes dependencies',
          () async {
            defaultRoot = bootBasicPackages(['bbb', 'aaa']);
            var packageGraph = await utils.bootBasicPackage(
              defaultRoot.path,
              packageMetaProvider,
              additionalArguments: ['--auto-include-dependencies'],
            );

            var sortedPackages = [...packageGraph.localPackages]..sort();
            expect(
              sortedPackages.map((c) => c.name),
              orderedEquals(['default', 'Dart', 'aaa', 'bbb']),
            );
          },
        );

        test('packages named in --package-order option come first', () async {
          defaultRoot = bootBasicPackages(['aaa', 'bbb', 'ccc']);
          var packageGraph = await utils.bootBasicPackage(
            defaultRoot.path,
            packageMetaProvider,
            additionalArguments: [
              '--auto-include-dependencies',
              '--package-order=bbb,aaa',
            ],
          );

          var sortedPackages = [...packageGraph.localPackages]..sort();
          expect(
            sortedPackages.map((c) => c.name),
            orderedEquals(['bbb', 'aaa', 'default', 'Dart', 'ccc']),
          );
        });
      });
    },
  );
}

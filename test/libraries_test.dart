// Copyright (c) 2020, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

import 'package:analyzer/file_system/memory_file_system.dart';
import 'package:analyzer_testing/utilities/extensions/resource_provider.dart';
import 'package:dartdoc/src/model/model.dart';
import 'package:test/test.dart';

import 'dartdoc_test_base.dart';
import 'src/test_descriptor_utils.dart' as d;
import 'src/utils.dart';

void main() {
  group('LibrariesTest', () {
    late DartdocTestBase testBase;

    setUp(() async {
      testBase = DartdocTestBase(libraryName: 'libraries');
      await testBase.setUp();
    });

    test('test_publicLibrary', () async {
      var library = await testBase.bootPackageWithLibrary(
        'var x = 1;',
        libraryFilePath: 'lib/library.dart',
      );

      expect(library.name, 'libraries');
      expect(library.qualifiedName, 'libraries');
      expect(library.href, '${testBase.placeholder}libraries/');
    });

    test('test_library_containsClassWithSameNameAsDartSdk', () async {
      var library = await testBase.bootPackageWithLibrary(
        'export "dart:io";',
        libraryFilePath: 'lib/library.dart',
      );

      expect(library.classes.named('FileSystemEntity').linkedName,
          '<a href="${testBase.dartSdkUrlPrefix}/dart-io/FileSystemEntity-class.html">FileSystemEntity</a>');
    });

    test('test_publicLibrary_unnamed', () async {
      var library = (await testBase
              .bootPackageFromFiles([d.file('lib/lib1.dart', 'library;')]))
          .libraries
          .named('lib1');

      expect(library.name, 'lib1');
      expect(library.qualifiedName, 'lib1');
      expect(library.href, '${testBase.placeholder}lib1/');
      expect(library.redirectingPath, 'lib1/lib1-library.html');
    });

    test('test_exportedLibrary', () async {
      var library = await testBase.bootPackageWithLibrary(
        'var x = 1;',
        libraryFilePath: 'lib/src/library.dart',
        extraFiles: [
          d.dir('lib', [
            d.file('public.dart', '''
export 'src/library.dart';
''')
          ]),
        ],
      );
      expect(library.qualifiedName, 'libraries');
      expect(library.name, 'libraries');
      expect(library.href, '${testBase.placeholder}public/');
    });

    test('test_documentationComment_beforeLibraryDirective', () async {
      var library = (await testBase.bootPackageFromFiles([
        d.file('lib/lib1.dart', '''
/// Docs for the library.
library;

/// Not library docs.
import 'dart:async';
'''),
      ]))
          .libraries
          .named('lib1');

      expect(library.hasDocumentationComment, isTrue);
      expect(library.documentation, 'Docs for the library.');
    });

    test('test_documentationComment_beforeNamedLibraryDirective', () async {
      var library = (await testBase.bootPackageFromFiles([
        d.file('lib/lib1.dart', '''
/// Docs for the library.
library lib1;
'''),
      ]))
          .libraries
          .named('lib1');

      expect(library.documentation, 'Docs for the library.');
    });

    // Without a `library` directive, the analyzer attaches the doc comment of
    // the first directive to the library. The documentation comment
    // specification does not recognize that placement, so dartdoc ignores it.
    test('test_documentationComment_noLibraryDirective_beforeImport', () async {
      var library = (await testBase.bootPackageFromFiles([
        d.file('lib/lib1.dart', '''
/// Not library docs.
import 'dart:async';

class C {}
'''),
      ]))
          .libraries
          .named('lib1');

      expect(library.hasDocumentationComment, isFalse);
      expect(library.documentationComment, isNull);
      expect(library.documentation, isEmpty);
      expect(library.classes.named('C').documentation, isEmpty);
    });

    test('test_documentationComment_noLibraryDirective_beforeExport', () async {
      var library = (await testBase.bootPackageFromFiles([
        d.file('lib/lib1.dart', '''
/** Not library docs. */
export 'dart:async' show Future;
'''),
      ]))
          .libraries
          .named('lib1');

      expect(library.hasDocumentationComment, isFalse);
      expect(library.documentation, isEmpty);
    });

    test('test_documentationComment_noLibraryDirective_beforePart', () async {
      var library = (await testBase.bootPackageFromFiles([
        d.file('lib/lib1.dart', '''
/// Not library docs.
part 'lib1_part.dart';
'''),
        d.file('lib/lib1_part.dart', '''
part of 'lib1.dart';
'''),
      ]))
          .libraries
          .named('lib1');

      expect(library.hasDocumentationComment, isFalse);
      expect(library.documentation, isEmpty);
    });

    test('test_documentationComment_noDirectives', () async {
      var library = (await testBase.bootPackageFromFiles([
        d.file('lib/lib1.dart', '''
/// Docs for C.
class C {}
'''),
      ]))
          .libraries
          .named('lib1');

      expect(library.hasDocumentationComment, isFalse);
      expect(library.documentation, isEmpty);
      expect(library.classes.named('C').documentation, 'Docs for C.');
    });
  });
  group('LibrariesInAdditionalPackageTest', () {
    late _LibrariesInAdditionalPackageTest testBase;

    setUp(() async {
      testBase = _LibrariesInAdditionalPackageTest();
      await testBase.setUp();
    });

    test('test_dependencyPackageLibrary_noLibraryDirective', () async {
      var graph = await testBase.bootPackageWithInnerPackageLibrary(
          d.file('lib/lib2.dart', '// No content.'));
      var library = graph.libraries.named('lib2');

      expect(library.name, 'lib2');
      expect(library.qualifiedName, 'lib2');
      expect(library.href, '${testBase.placeholder}package-two_lib2/');
      expect(
        library.redirectingPath,
        'package-two_lib2/package-two_lib2-library.html',
      );
    });

    test('test_dependencyPackageLibrary_unnamedLibraryDirective', () async {
      var graph = await testBase.bootPackageWithInnerPackageLibrary(
          d.file('lib/lib2.dart', 'library;'));
      var library = graph.libraries.named('lib2');

      expect(library.name, 'lib2');
      expect(library.qualifiedName, 'lib2');
      expect(library.href, '${testBase.placeholder}package-two_lib2/');
      expect(
        library.redirectingPath,
        'package-two_lib2/package-two_lib2-library.html',
      );
    });

    test('test_dependencyPackageLibrary_namedLibraryDirective', () async {
      var graph = await testBase.bootPackageWithInnerPackageLibrary(
          d.file('lib/lib2.dart', 'library lib2;'));
      var library = graph.libraries.named('lib2');

      expect(library.name, 'lib2');
      expect(library.qualifiedName, 'lib2');
      expect(library.href, '${testBase.placeholder}lib2/');
      expect(library.redirectingPath, 'lib2/lib2-library.html');
    });
  });

  // TODO(srawlins): Migrate to test_reflective_loader tests.

  test('A named library', () async {
    var packageMetaProvider = testPackageMetaProvider;

    var packagePath = await d.createPackage(
      'test_package',
      libFiles: [
        d.file('lib.dart', '''
/// A doc comment.
///
/// **Details**.
library name.and.dots;
'''),
      ],
      resourceProvider:
          packageMetaProvider.resourceProvider as MemoryResourceProvider,
    );

    final packageGraph =
        await bootBasicPackage(packagePath, packageMetaProvider);
    final library = packageGraph.libraries.named('name.and.dots');
    expect(library.name, 'name.and.dots');
    expect(library.fullyQualifiedName, 'name.and.dots');
    expect(library.packageName, 'test_package');
    expect(library.documentationComment, '''
/// A doc comment.
///
/// **Details**.''');
    expect(library.documentation, '''
A doc comment.

**Details**.''');
    expect(library.oneLineDoc, 'A doc comment.');
  });

  test('An unnamed library', () async {
    var packageMetaProvider = testPackageMetaProvider;

    var packagePath = await d.createPackage(
      'test_package',
      libFiles: [
        d.file('lib.dart', '''
/// A doc comment.
///
/// **Details**.
library;
'''),
      ],
      resourceProvider:
          packageMetaProvider.resourceProvider as MemoryResourceProvider,
    );

    final packageGraph =
        await bootBasicPackage(packagePath, packageMetaProvider);
    final library = packageGraph.libraries.named('lib');
    expect(library.name, 'lib');
    expect(library.fullyQualifiedName, 'lib');
    expect(library.packageName, 'test_package');
    expect(library.documentationComment, '''
/// A doc comment.
///
/// **Details**.''');
    expect(library.documentation, '''
A doc comment.

**Details**.''');
    expect(library.oneLineDoc, 'A doc comment.');
  });

  test('Libraries are sorted properly', () async {
    var packageMetaProvider = testPackageMetaProvider;
    var resourceProvider =
        packageMetaProvider.resourceProvider as MemoryResourceProvider;

    var packagePath = await d.createPackage(
      'test_package',
      libFiles: [
        d.dir('d', [d.file('a.dart', '')]),
        d.dir('e', [d.file('a.dart', '')]),
        // Unnamed library with library directive.
        d.file('b.dart', 'library;'),
        // Unnamed library without library directives.
        d.file('c.dart', ''),
        d.file('d.dart', 'library;'),
        d.file('e.dart', ''),
      ],
      resourceProvider: resourceProvider,
    );

    final packageGraph =
        await bootBasicPackage(packagePath, packageMetaProvider);
    final daName =
        ResourceProviderExtension(resourceProvider).convertPath('d/a');
    final eaName =
        ResourceProviderExtension(resourceProvider).convertPath('e/a');
    final daLibrary = packageGraph.libraries.displayNamed(daName);
    final eaLibrary = packageGraph.libraries.displayNamed(eaName);
    final bLibrary = packageGraph.libraries.displayNamed('b');
    final cLibrary = packageGraph.libraries.displayNamed('c');
    final dLibrary = packageGraph.libraries.displayNamed('d');
    final eLibrary = packageGraph.libraries.displayNamed('e');
    var libraries = [
      daLibrary,
      eaLibrary,
      bLibrary,
      cLibrary,
      dLibrary,
      eLibrary,
    ]..sort(byName);
    expect(
      libraries.map((l) => l.displayName),
      containsAllInOrder(['b', 'c', 'd', daName, 'e', eaName]),
    );
  });

  test('libraries in SDK package have appropriate data',
      onPlatform: {'windows': Skip('Test does not work on Windows (#2446)')},
      () async {
    var packageMetaProvider = testPackageMetaProvider;
    var sdkFolder = packageMetaProvider.defaultSdkDir;

    var packageGraph = await bootBasicPackage(
        sdkFolder.path, packageMetaProvider,
        additionalArguments: [
          '--input',
          packageMetaProvider.defaultSdkDir.path,
        ]);

    var localPackages = packageGraph.localPackages;
    expect(localPackages, hasLength(1));
    var sdkPackage = localPackages.single;
    expect(sdkPackage.name, equals('Dart'));

    var dartAsyncLib = sdkPackage.libraries.named('dart:async');
    expect(dartAsyncLib.name, 'dart:async');
    expect(dartAsyncLib.dirName, 'dart-async');
    expect(dartAsyncLib.href, '${htmlBasePlaceholder}dart-async/');
  });
}

class _LibrariesInAdditionalPackageTest extends DartdocTestBase {
  @override
  String get libraryName => 'libraries';

  @override
  Map<String, String> get pubDependencyPaths => const {'two': './vendor/two'};

  /// Boots up a package with an additional dependency package inside.
  ///
  /// This emulates the Flutter SDK layout (or the fake layout created by
  /// Flutter's `create_api_docs.dart` script), so that we have libraries whose
  /// `dirName` contains long text based on the package URI, something like
  /// 'package-two_lib2'.
  Future<PackageGraph> bootPackageWithInnerPackageLibrary(
    d.FileDescriptor libraryFile,
  ) {
    return bootPackageFromFiles(
      [
        d.file('lib/lib1.dart', "import 'package:two/lib2.dart';"),
        d.dir(
          ResourceProviderExtension(resourceProvider).convertPath('vendor/two'),
          [
            d.file('pubspec.yaml', '''
name: two
version: 0.0.1
'''),
            libraryFile,
          ],
        ),
      ],
      additionalArguments: [
        '--auto-include-dependencies',
      ],
    );
  }
}

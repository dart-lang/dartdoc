// Copyright (c) 2023, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

import 'dart:convert';

import 'package:dartdoc/src/generator/generator_utils.dart';
import 'package:dartdoc/src/model/kind.dart';
import 'package:dartdoc/src/model/model.dart';
import 'package:dartdoc/src/model_utils.dart';
import 'package:test/test.dart';

import 'dartdoc_test_base.dart';
import 'src/utils.dart';

void main() {
  if (recordsAllowed) {
    group('SearchIndexTest', () {
      late _SearchIndexTest testBase;

      setUp(() async {
        testBase = _SearchIndexTest();
        await testBase.setUp();
      });

      test('test_class', () async {
        var jsonIndex = await testBase.jsonIndexForPackageWithLibrary('''
/// A class.
class C {}
''');
        var classItem = jsonIndex.named('index_json.C');

        expect(classItem['kind'], equals(Kind.class_.index));
        expect(classItem['overriddenDepth'], isNull);
        expect(classItem['desc'], equals('A class.'));
        expect(
          classItem['enclosedBy'],
          equals({
            'name': 'index_json',
            'kind': Kind.library.index,
            'href': '%%__HTMLBASE_dartdoc_internal__%%index_json/',
          }),
        );
      });

      test('test_library', () async {
        var jsonIndex = await testBase.jsonIndexForPackageWithLibrary('''
/// A library.
library;
''');
        var libraryItem = jsonIndex.named('index_json');

        expect(libraryItem['kind'], equals(Kind.library.index));
        expect(libraryItem['overriddenDepth'], isNull);
        // TODO(srawlins): Should not be blank.
        expect(libraryItem['desc'], equals(''));
      });

      test('test_method', () async {
        var jsonIndex = await testBase.jsonIndexForPackageWithLibrary('''
class C {
  /// A method.
  void m() {}
}
''');
        var methodItem = jsonIndex.named('index_json.C.m');

        expect(methodItem['kind'], equals(Kind.method.index));
        expect(methodItem['overriddenDepth'], equals(0));
        expect(methodItem['desc'], equals('A method.'));
        expect(
          methodItem['enclosedBy'],
          equals({
            'name': 'C',
            'kind': Kind.class_.index,
            'href': '%%__HTMLBASE_dartdoc_internal__%%index_json/C-class.html',
          }),
        );
      });

      test('test_overriddenMethod', () async {
        var jsonIndex = await testBase.jsonIndexForPackageWithLibrary('''
class C {
  void m() {}
}
class D extends C {
  /// A method.
  @override
  void m() {}
}
''');
        var methodItem = jsonIndex.named('index_json.D.m');

        expect(methodItem['kind'], equals(Kind.method.index));
        expect(methodItem['overriddenDepth'], equals(1));
        expect(methodItem['desc'], equals('A method.'));
        expect(
          methodItem['enclosedBy'],
          equals({
            'name': 'D',
            'kind': Kind.class_.index,
            'href': '%%__HTMLBASE_dartdoc_internal__%%index_json/D-class.html',
          }),
        );
      });

      test('test_sdkPackageRank_core', () async {
        var jsonIndex = await testBase.jsonIndexForPackageWithLibrary(
          actAsFlutter: true,
          '''
/// A library.
library;
''',
        );
        var classItem = jsonIndex.named('dart:core.List');

        expect(classItem['kind'], equals(Kind.class_.index));
        expect(classItem['packageRank'], equals(10));
      });

      test('test_sdkPackageRank_nonCore', () async {
        var jsonIndex = await testBase.jsonIndexForPackageWithLibrary(
          actAsFlutter: true,
          '''
/// A library.
library;
''',
        );
        var classItem = jsonIndex.named('dart:io.File');

        expect(classItem['kind'], equals(Kind.class_.index));
        expect(classItem['packageRank'], equals(15));
      });

      test('test_deprecatedElement_packageRank', () async {
        var jsonIndex = await testBase.jsonIndexForPackageWithLibrary('''
class Active {}

@Deprecated('Use Active instead.')
class Old {}
''');
        expect(jsonIndex.named('index_json.Active')['packageRank'], equals(0));
        expect(jsonIndex.named('index_json.Old')['packageRank'], equals(1000));
      });

      test('test_deprecatedLibraryMember_packageRank', () async {
        var jsonIndex = await testBase.jsonIndexForPackageWithLibrary(
          libraryPreamble: "@Deprecated('Use another library.')",
          '''
class Member {}
''',
        );
        expect(jsonIndex.named('index_json')['packageRank'], equals(1000));
        expect(
          jsonIndex.named('index_json.Member')['packageRank'],
          equals(1000),
        );
      });
    });
  }
}

class _SearchIndexTest extends DartdocTestBase {
  _SearchIndexTest()
    : super(
        libraryName: 'index_json',
        // We need the "unreachable" SDK libraries in order to include the
        // non-"core" ones like 'dart:io'.
        skipUnreachableSdkLibraries: false,
      );

  /// Returns the JSON-decoded text of the search index which is generated with
  /// the elements from [libraryContent].
  ///
  /// Specify `actAsFlutter: true` to auto-include dependencies, and to specify
  /// a package order with "flutter" and "Dart".
  Future<List<Map<String, dynamic>>> jsonIndexForPackageWithLibrary(
    String libraryContent, {
    bool actAsFlutter = false,
    String libraryPreamble = '',
  }) async {
    var library = await bootPackageWithLibrary(
      libraryContent,
      libraryPreamble: libraryPreamble,
      additionalArguments: actAsFlutter
          ? const ['--auto-include-dependencies']
          : const [],
    );
    var libraries = [
      library,
      if (actAsFlutter)
        ...library.packageGraph.libraries.where(
          (l) => l.name.startsWith('dart:'),
        ),
    ];
    // TODO(srawlins): `Library.allModelElements` is not a great fit for this
    // test, because we can only calculate the `href` properties of canonical,
    // documented elements. But this filter gets us approximately what we want.
    var elements = libraries.expand(
      (library) => library.allModelElements
          .whereDocumentedIn(library)
          .where((e) => e is! TypeParameter)
          .where(
            (e) => e is ContainerMember
                ? e.enclosingElement.canonicalLibrary != null
                : e.canonicalLibrary != null,
          ),
    );
    var text = generateSearchIndexJson(
      elements,
      packageOrder: actAsFlutter ? const ['flutter', 'Dart'] : const [],
      pretty: false,
    );
    return (jsonDecode(text) as List).cast<Map<String, dynamic>>();
  }
}

extension on List<Map<String, dynamic>> {
  Map<String, dynamic> named(String qualifiedName) =>
      firstWhere((e) => e['qualifiedName'] == qualifiedName);
}

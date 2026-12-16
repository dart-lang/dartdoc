// Copyright (c) 2026, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion A reference in a doc comment (e.g., `[name]`) can link to any
/// Dart element that is visible from the Dart scope of the documented element.
/// ...
/// This includes:
/// ...
/// - Enums (e.g., `[MyEnum]`)
/// @author sgrekhov22@gmail.com
library;

import 'package:test/test.dart';

import '../src/utils.dart';
import 'co19_test_base.dart';

void main() {
  // Verifies that enums are referenceable elements, i.e. that a reference `[E]`
  // in a doc comment is resolved to the enum `E` and rendered as a link to the
  // documentation page of the enum.
  group('ReferenceableEnumsTest', () {
    late _ReferenceableEnumsTest testBase;

    setUp(() async {
      testBase = _ReferenceableEnumsTest();
      await testBase.setUp();
    });

    // Check that an enum can be referenced from its own doc comment.
    test('test_fromItself', () async {
      var library = await testBase.bootPackageWithLibrary('''
/// Reference to [E].
enum E { e0 }
''');
      expect(library.enums.named('E').documentationAsHtml,
          '<p>Reference to ${testBase._linkToE}.</p>');
    });

    // Check that enums with `with` and `implements` clauses can be referenced.
    test('test_enumClauses', () async {
      var library = await testBase.bootPackageWithLibrary('''
mixin M {}

enum E1 { e0 }
enum E2 with M { e0 }
enum E3 implements Comparable<E3> {
  e0;

  int compareTo(E3 other) => 0;
}
enum E4 with M implements Comparable<E4> {
  e0;

  int compareTo(E4 other) => 0;
}

/// [E1], [E2], [E3], [E4].
void f() {}
''');
      var links = [
        for (var i = 1; i <= 4; i++)
          '<a href="${testBase.linkPrefix}/E$i.html">E$i</a>'
      ];
      expect(library.functions.named('f').documentationAsHtml,
          '<p>${links.join(', ')}.</p>');
    });

    // Check that enhanced enums, i.e. enums with fields, constructors and
    // members, including an enum with a primary constructor, can be
    // referenced.
    test('test_enhancedEnum', () async {
      var library = await testBase.bootPackageWithLibrary('''
enum E1 {
  e0(0);

  final int x;
  const E1(this.x);

  static const c = 0;
  int get g => x;
  void m() {}
}

enum E2(final int x) {
  e0(0);
}

/// [E1], [E2].
void f() {}
''');
      var links = [
        for (var i = 1; i <= 2; i++)
          '<a href="${testBase.linkPrefix}/E$i.html">E$i</a>'
      ];
      expect(library.functions.named('f').documentationAsHtml,
          '<p>${links.join(', ')}.</p>');
    });

    // Check that a generic enum can be referenced by its name.
    test('test_genericEnum', () async {
      var library = await testBase.bootPackageWithLibrary('''
enum E<T extends num, R> { e0 }

/// Reference to [E].
void f() {}
''');
      expect(library.functions.named('f').documentationAsHtml,
          '<p>Reference to ${testBase._linkToE}.</p>');
    });

    // Check that an enum named `index` can be referenced. The documentation
    // page of such an enum gets a special file name, so that it does not
    // conflict with the `index.html` page of the library.
    test('test_enumNamedIndex', () async {
      var library = await testBase.bootPackageWithLibrary('''
enum index { e0 }

/// Reference to [index].
void f() {}
''');
      expect(
          library.functions.named('f').documentationAsHtml,
          '<p>Reference to '
          '<a href="${testBase.linkPrefix}/index-enum.html">index</a>.</p>');
    });
  });
}

class _ReferenceableEnumsTest extends Co19TestBase {
  String get _linkToE => '<a href="$linkPrefix/E.html">E</a>';
}

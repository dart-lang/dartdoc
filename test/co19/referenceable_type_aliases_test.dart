// Copyright (c) 2026, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion A reference in a doc comment (e.g., `[name]`) can link to any
/// Dart element that is visible from the Dart scope of the documented element.
/// ...
/// This includes:
/// ...
/// - Type aliases (Typedefs) (e.g., `[MyTypedef]`)
/// @author sgrekhov22@gmail.com
library;

import 'package:test/test.dart';

import '../src/utils.dart';
import 'co19_test_base.dart';

void main() {
  // Verifies that type aliases are referenceable elements, i.e. that a
  // reference `[T]` in a doc comment is resolved to the type alias `T` (and not
  // to the aliased type) and rendered as a link to the documentation page of
  // the type alias.
  group('ReferenceableTypeAliasesTest', () {
    late _ReferenceableTypeAliasesTest testBase;

    setUp(() async {
      testBase = _ReferenceableTypeAliasesTest();
      await testBase.setUp();
    });

    // Check that a type alias can be referenced from its own doc comment.
    test('test_fromItself', () async {
      var library = await testBase.bootPackageWithLibrary('''
/// Reference to [T].
typedef T = int;
''');
      expect(
        library.typedefs.named('T').documentationAsHtml,
        '<p>Reference to ${testBase._linkToT}.</p>',
      );
    });

    // Check that aliases of types of different kinds can be referenced.
    test('test_aliasedTypes', () async {
      var library = await testBase.bootPackageWithLibrary('''
class C {}
mixin M {}
enum E { e0 }
extension type ET(int _) {}

typedef T1 = C;
typedef T2 = M;
typedef T3 = E;
typedef T4 = ET;
typedef T5 = C?;
typedef T6 = List<int>;
typedef T7 = void Function(int);
typedef T8 = (int, {String s});
typedef T9 = Function;
typedef T10 = void;
typedef T11 = dynamic;
typedef T12 = Never;
typedef T13 = T1;

/// [T1], [T2], [T3], [T4], [T5], [T6], [T7], [T8], [T9], [T10], [T11], [T12],
/// [T13].
void f() {}
''');
      var links = [
        for (var i = 1; i <= 13; i++)
          '<a href="${testBase.linkPrefix}/T$i.html">T$i</a>',
      ];
      expect(
        library.functions.named('f').documentationAsHtml,
        '<p>${links.take(12).join(', ')},\n${links.last}.</p>',
      );
    });

    // Check that an old-style function type alias can be referenced.
    //
    // Old-style typedefs become an error in Dart 4.0
    // (dart-lang/language#2901), so this test pins a 3.x language version.
    test('test_oldStyleTypedef', () async {
      var library = await testBase.bootPackageWithLibrary('''
typedef void T(int x);

/// Reference to [T].
void f() {}
''', libraryPreamble: '// @dart=3.15');
      expect(
        library.functions.named('f').documentationAsHtml,
        '<p>Reference to ${testBase._linkToT}.</p>',
      );
    });

    // Check that generic type aliases can be referenced by their names.
    test('test_genericTypeAlias', () async {
      var library = await testBase.bootPackageWithLibrary('''
typedef T1<X extends num, Y> = Map<X, Y>;
typedef T2<X extends num, Y> = Y Function(X);
typedef T3<X extends num, Y> = (X, {Y y});

/// [T1], [T2], [T3].
void f() {}
''');
      var links = [
        for (var i = 1; i <= 3; i++)
          '<a href="${testBase.linkPrefix}/T$i.html">T$i</a>',
      ];
      expect(
        library.functions.named('f').documentationAsHtml,
        '<p>${links.join(', ')}.</p>',
      );
    });
  });
}

class _ReferenceableTypeAliasesTest extends Co19TestBase {
  String get _linkToT => '<a href="$linkPrefix/T.html">T</a>';
}

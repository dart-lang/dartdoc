// Copyright (c) 2026, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion A reference in a doc comment (e.g., `[name]`) can link to any
/// Dart element that is visible from the Dart scope of the documented element.
/// ...
/// This includes:
/// ...
/// - Mixins (e.g., `[MyMixin]`)
/// @author sgrekhov22@gmail.com
library;

import 'package:test/test.dart';
import 'package:test_reflective_loader/test_reflective_loader.dart';

import '../src/utils.dart';
import 'co19_test_base.dart';

void main() {
  defineReflectiveSuite(() {
    defineReflectiveTests(ReferenceableMixinsTest);
  });
}

/// Verifies that mixins are referenceable elements, i.e. that a reference `[M]`
/// in a doc comment is resolved to the mixin `M` and rendered as a link to the
/// documentation page of the mixin.
@reflectiveTest
class ReferenceableMixinsTest extends Co19TestBase {
  String get _linkToM => '<a href="$linkPrefix/M-mixin.html">M</a>';

  /// Check that a mixin can be referenced from its own doc comment.
  void test_fromItself() async {
    var library = await bootPackageWithLibrary('''
/// Reference to [M].
mixin M {}
''');
    expect(library.mixins.named('M').documentationAsHtml,
        '<p>Reference to $_linkToM.</p>');
  }

  /// Check that mixins with the `base` modifier and with `on` and `implements`
  /// clauses can be referenced.
  void test_mixinModifiersAndClauses() async {
    var library = await bootPackageWithLibrary('''
class A {}

mixin M1 {}
base mixin M2 {}
mixin M3 on A {}
mixin M4 implements A {}
base mixin M5 on A implements Comparable<A> {}

/// [M1], [M2], [M3], [M4], [M5].
void f() {}
''');
    var links = [
      for (var i = 1; i <= 5; i++)
        '<a href="$linkPrefix/M$i-mixin.html">M$i</a>'
    ];
    expect(library.functions.named('f').documentationAsHtml,
        '<p>${links.join(', ')}.</p>');
  }

  /// Check that a generic mixin can be referenced by its name.
  void test_genericMixin() async {
    var library = await bootPackageWithLibrary('''
mixin M<T extends num, R> {}

/// Reference to [M].
void f() {}
''');
    expect(library.functions.named('f').documentationAsHtml,
        '<p>Reference to $_linkToM.</p>');
  }
}

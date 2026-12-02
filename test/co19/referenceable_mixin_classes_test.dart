// Copyright (c) 2026, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion A reference in a doc comment (e.g., `[name]`) can link to any
/// Dart element that is visible from the Dart scope of the documented element.
/// ...
/// This includes:
/// ...
/// - Classes (e.g., `[MyClass]`)
/// - Mixins (e.g., `[MyMixin]`)
/// @author sgrekhov22@gmail.com
library;

import 'package:test/test.dart';
import 'package:test_reflective_loader/test_reflective_loader.dart';

import '../src/utils.dart';
import 'co19_test_base.dart';

void main() {
  defineReflectiveSuite(() {
    defineReflectiveTests(ReferenceableMixinClassesTest);
  });
}

/// Verifies that mixin classes are referenceable elements, i.e. that a
/// reference `[MC]` in a doc comment is resolved to the mixin class `MC` and
/// rendered as a link to the documentation page of the mixin class.
@reflectiveTest
class ReferenceableMixinClassesTest extends Co19TestBase {
  String get _linkToMC => '<a href="$linkPrefix/MC-class.html">MC</a>';

  /// Check that a mixin class can be referenced from its own doc comment.
  void test_fromItself() async {
    var library = await bootPackageWithLibrary('''
/// Reference to [MC].
mixin class MC {}
''');
    expect(library.classes.named('MC').documentationAsHtml,
        '<p>Reference to $_linkToMC.</p>');
  }

  /// Check that mixin classes with class modifiers can be referenced.
  void test_mixinClassModifiers() async {
    var library = await bootPackageWithLibrary('''
mixin class MC1 {}
base mixin class MC2 {}
abstract mixin class MC3 {}
abstract base mixin class MC4 {}

/// [MC1], [MC2], [MC3], [MC4].
void f() {}
''');
    var links = [
      for (var i = 1; i <= 4; i++)
        '<a href="$linkPrefix/MC$i-class.html">MC$i</a>'
    ];
    expect(library.functions.named('f').documentationAsHtml,
        '<p>${links.join(', ')}.</p>');
  }

  /// Check that a generic mixin class can be referenced by its name.
  void test_genericMixinClass() async {
    var library = await bootPackageWithLibrary('''
mixin class MC<T extends num, R> {}

/// Reference to [MC].
void f() {}
''');
    expect(library.functions.named('f').documentationAsHtml,
        '<p>Reference to $_linkToMC.</p>');
  }

  /// Check that a mixin class declared in the `dart:core` library can be
  /// referenced.
  void test_dartCoreMixinClass() async {
    var library = await bootPackageWithLibrary('''
/// Reference to [Iterable].
void f() {}
''');
    expect(
        library.functions.named('f').documentationAsHtml,
        '<p>Reference to '
        '<a href="$dartCoreUrlPrefix/Iterable-class.html">Iterable</a>.</p>');
  }
}

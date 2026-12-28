// Copyright (c) 2026, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion A reference in a doc comment (e.g., `[name]`) can link to any
/// Dart element that is visible from the Dart scope of the documented element.
/// ...
/// This includes:
/// ...
/// - Functions (e.g., `[myTopLevelFunction]`)
/// @author sgrekhov22@gmail.com
library;

import 'package:test/test.dart';

import '../src/utils.dart';
import 'co19_test_base.dart';

void main() {
  // Verifies that top-level functions are referenceable elements, i.e. that a
  // reference `[foo]` in a doc comment is resolved to the top-level function
  // `foo` and rendered as a link to the documentation page of the function.
  group('ReferenceableFunctionsTest', () {
    late _ReferenceableFunctionsTest testBase;

    setUp(() async {
      testBase = _ReferenceableFunctionsTest();
      await testBase.setUp();
    });

    // Check that a function can be referenced from its own doc comment.
    test('test_fromItself', () async {
      var library = await testBase.bootPackageWithLibrary('''
/// Reference to [foo].
void foo() {}
''');
      expect(
        library.functions.named('foo').documentationAsHtml,
        '<p>Reference to ${testBase._linkToFoo}.</p>',
      );
    });

    // Check that functions with different kinds of parameters can be
    // referenced.
    test('test_functionParameters', () async {
      var library = await testBase.bootPackageWithLibrary('''
void foo1(int x) {}
void foo2([int x = 0]) {}
void foo3({int x = 0}) {}
void foo4({required int x}) {}
void foo5(int x, [int? y]) {}
void foo6(int x, {required int y, int? z}) {}

/// [foo1], [foo2], [foo3], [foo4], [foo5], [foo6].
class C {}
''');
      var links = [
        for (var i = 1; i <= 6; i++)
          '<a href="${testBase.linkPrefix}/foo$i.html">foo$i</a>',
      ];
      expect(
        library.classes.named('C').documentationAsHtml,
        '<p>${links.join(', ')}.</p>',
      );
    });

    // Check that asynchronous functions and generators can be referenced.
    test('test_functionModifiers', () async {
      var library = await testBase.bootPackageWithLibrary('''
int foo1() => 0;
Future<void> foo2() async {}
Iterable<int> foo3() sync* {}
Stream<int> foo4() async* {}

/// [foo1], [foo2], [foo3], [foo4].
class C {}
''');
      var links = [
        for (var i = 1; i <= 4; i++)
          '<a href="${testBase.linkPrefix}/foo$i.html">foo$i</a>',
      ];
      expect(
        library.classes.named('C').documentationAsHtml,
        '<p>${links.join(', ')}.</p>',
      );
    });

    // Check that external functions can be referenced, both from their own doc
    // comments and from a doc comment of another element.
    test('test_externalFunction', () async {
      var library = await testBase.bootPackageWithLibrary('''
/// Reference to [foo].
external void foo();

external int foo1(int x, {required int y});
external T foo2<T>(T t);

/// [foo], [foo1], [foo2].
class C {}
''');
      expect(
        library.functions.named('foo').documentationAsHtml,
        '<p>Reference to ${testBase._linkToFoo}.</p>',
      );
      var links = [
        testBase._linkToFoo,
        for (var i = 1; i <= 2; i++)
          '<a href="${testBase.linkPrefix}/foo$i.html">foo$i</a>',
      ];
      expect(
        library.classes.named('C').documentationAsHtml,
        '<p>${links.join(', ')}.</p>',
      );
    });

    // Check that a generic function can be referenced by its name.
    test('test_genericFunction', () async {
      var library = await testBase.bootPackageWithLibrary('''
void foo<T extends num, R>() {}

/// Reference to [foo].
class C {}
''');
      expect(
        library.classes.named('C').documentationAsHtml,
        '<p>Reference to ${testBase._linkToFoo}.</p>',
      );
    });

    // Check that a function declared in the `dart:core` library can be
    // referenced.
    test('test_dartCoreFunction', () async {
      var library = await testBase.bootPackageWithLibrary('''
/// Reference to [print] and [identical].
class C {}
''');
      expect(
        library.classes.named('C').documentationAsHtml,
        '<p>Reference to '
        '<a href="${testBase.dartCoreUrlPrefix}/print.html">print</a> and '
        '<a href="${testBase.dartCoreUrlPrefix}/identical.html">identical</a>.'
        '</p>',
      );
    });
  });
}

class _ReferenceableFunctionsTest extends Co19TestBase {
  String get _linkToFoo => '<a href="$linkPrefix/foo.html">foo</a>';
}

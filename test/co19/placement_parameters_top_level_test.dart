// Copyright (c) 2026, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion While not strictly disallowed by the language, any other
/// placement of a comment with the `///` syntax, is not considered a doc
/// comment, and hence should be ignored by documentation tools.
/// @author sgrekhov22@gmail.com
library;

import 'package:test/test.dart';

import '../src/utils.dart';
import 'co19_test_base.dart';

void main() {
  group('PlacementParametersTopLevelTest', () {
    late Co19TestBase testBase;

    setUp(() async {
      testBase = Co19TestBase();
      await testBase.setUp();
    });

    // Check that doc comments placed inside a parameter list of a top-level
    // function are not associated with the function.
    test('test_functionParameters1', () async {
      var library = await testBase.bootPackageWithLibrary('''
void foo(/// Line 1
  int x, [
  /// Line 2
  int y = 0]) {}

void bar({
  /// Line 3
  int x = 0,
  /// Line 4
  required int y}) {}
''');
      var foo = library.functions.named('foo');
      expect(foo.documentation, isEmpty);
      var bar = library.functions.named('bar');
      expect(bar.documentation, isEmpty);
    });

    // Check that doc comments placed inside a parameter list of a top-level
    // function are ignored.
    failingTest(
      'test_functionParameters2',
      reason:
          'Parameter.documentation does not ignore doc comments on '
          'non-declaring parameters (spec v1.2, §6.2.3)',
      () async {
        var library = await testBase.bootPackageWithLibrary('''
void foo(/// Line 1
  int x, [
  /// Line 2
  int y = 0]) {}

void bar({
  /// Line 3
  int x = 0,
  /// Line 4
  required int y}) {}
''');
        var foo = library.functions.named('foo');
        expect(foo.parameters.named('x').documentation, isEmpty);
        expect(foo.parameters.named('y').documentation, isEmpty);
        var bar = library.functions.named('bar');
        expect(bar.parameters.named('x').documentation, isEmpty);
        expect(bar.parameters.named('y').documentation, isEmpty);
      },
    );

    // Check that block-based doc comments placed inside a parameter list of a
    // top-level function are not associated with the function.
    test('test_blockFunctionParameters1', () async {
      var library = await testBase.bootPackageWithLibrary('''
void foo(/** Line 1 */ int x, [
  /** Line 2
   */
  int y = 0]) {}

void bar({
  /** Line 3 */
  int x = 0,
  /** Line 4
   */
  required int y}) {}
''');
      var foo = library.functions.named('foo');
      expect(foo.documentation, isEmpty);
      var bar = library.functions.named('bar');
      expect(bar.documentation, isEmpty);
    });

    // Check that block-based doc comments placed inside a parameter list of a
    // top-level function are ignored.
    failingTest(
      'test_blockFunctionParameters2',
      reason:
          'Parameter.documentation does not ignore doc comments on '
          'non-declaring parameters (spec v1.2, §6.2.3)',
      () async {
        var library = await testBase.bootPackageWithLibrary('''
void foo(/** Line 1 */ int x, [
  /** Line 2
   */
  int y = 0]) {}

void bar({
  /** Line 3 */
  int x = 0,
  /** Line 4
   */
  required int y}) {}
''');
        var foo = library.functions.named('foo');
        expect(foo.parameters.named('x').documentation, isEmpty);
        expect(foo.parameters.named('y').documentation, isEmpty);
        var bar = library.functions.named('bar');
        expect(bar.parameters.named('x').documentation, isEmpty);
        expect(bar.parameters.named('y').documentation, isEmpty);
      },
    );

    // Check that doc comments placed inside a parameter list of a top-level
    // setter are not associated with the setter.
    test('test_setterParameters1', () async {
      var library = await testBase.bootPackageWithLibrary('''
set foo(/// Line 1
  int x) {}

set bar(
  /// Line 2
  int x) {}
''');
      var foo = library.properties.named('foo');
      expect(foo.documentation, isEmpty);
      var bar = library.properties.named('bar');
      expect(bar.documentation, isEmpty);
    });

    // Check that doc comments placed inside a parameter list of a top-level
    // setter are ignored.
    failingTest(
      'test_setterParameters2',
      reason:
          'Parameter.documentation does not ignore doc comments on '
          'non-declaring parameters (spec v1.2, §6.2.3)',
      () async {
        var library = await testBase.bootPackageWithLibrary('''
set foo(/// Line 1
  int x) {}

set bar(
  /// Line 2
  int x) {}
''');
        var foo = library.properties.named('foo');
        expect(foo.parameters.named('x').documentation, isEmpty);
        var bar = library.properties.named('bar');
        expect(bar.parameters.named('x').documentation, isEmpty);
      },
    );

    // Check that block-based doc comments placed inside a parameter list of a
    // top-level setter are not associated with the setter.
    test('test_blockSetterParameters1', () async {
      var library = await testBase.bootPackageWithLibrary('''
set foo(/** Line 1 */ int x) {}

set bar(
  /** Line 2
   */
  int x) {}
''');
      var foo = library.properties.named('foo');
      expect(foo.documentation, isEmpty);
      var bar = library.properties.named('bar');
      expect(bar.documentation, isEmpty);
    });

    // Check that block-based doc comments placed inside a parameter list of a
    // top-level setter are ignored.
    failingTest(
      'test_blockSetterParameters2',
      reason:
          'Parameter.documentation does not ignore doc comments on '
          'non-declaring parameters (spec v1.2, §6.2.3)',
      () async {
        var library = await testBase.bootPackageWithLibrary('''
set foo(/** Line 1 */ int x) {}

set bar(
  /** Line 2
   */
  int x) {}
''');
        var foo = library.properties.named('foo');
        expect(foo.parameters.named('x').documentation, isEmpty);
        var bar = library.properties.named('bar');
        expect(bar.parameters.named('x').documentation, isEmpty);
      },
    );
  });
}

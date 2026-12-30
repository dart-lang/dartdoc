// Copyright (c) 2026, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion A reference in a doc comment (e.g., `[name]`) can link to any
/// Dart element that is visible from the Dart scope of the documented element.
/// ...
/// This includes:
/// ...
/// - Variables and constants (e.g., `[myTopLevelVar]`)
/// @author sgrekhov22@gmail.com
library;

import 'package:test/test.dart';

import '../src/utils.dart';
import 'co19_test_base.dart';

void main() {
  // Verifies that top-level variables and constants are referenceable elements,
  // i.e. that a reference `[v]` in a doc comment is resolved to the top-level
  // variable or constant `v` and rendered as a link to its documentation page.
  group('ReferenceableVariablesTest', () {
    late _ReferenceableVariablesTest testBase;

    setUp(() async {
      testBase = _ReferenceableVariablesTest();
      await testBase.setUp();
    });

    // Check that a variable can be referenced from its own doc comment.
    test('test_variableFromItself', () async {
      var library = await testBase.bootPackageWithLibrary('''
/// Reference to [v].
int v = 0;
''');
      expect(
        library.properties.named('v').documentationAsHtml,
        '<p>Reference to ${testBase._linkToVariable('v')}.</p>',
      );
    });

    // Check that a constant can be referenced from its own doc comment.
    test('test_constantFromItself', () async {
      var library = await testBase.bootPackageWithLibrary('''
/// Reference to [c].
const c = 0;
''');
      expect(
        library.constants.named('c').documentationAsHtml,
        '<p>Reference to ${testBase._linkToConstant('c')}.</p>',
      );
    });

    // Check that variables with different modifiers, with and without an
    // explicit type, can be referenced.
    test('test_variableModifiers', () async {
      var library = await testBase.bootPackageWithLibrary('''
var v1 = 0;
int? v2;
final v3 = 0;
final int v4 = 0;
late int v5;
late final int v6;
late final v7 = 0;

/// [v1], [v2], [v3], [v4], [v5], [v6], [v7].
void f() {}
''');
      var links = [
        for (var i = 1; i <= 7; i++) testBase._linkToVariable('v$i'),
      ];
      expect(
        library.functions.named('f').documentationAsHtml,
        '<p>${links.join(', ')}.</p>',
      );
    });

    // Check that constants with and without an explicit type can be referenced.
    test('test_constants', () async {
      var library = await testBase.bootPackageWithLibrary('''
const c1 = 0;
const int c2 = 0;

/// [c1], [c2].
void f() {}
''');
      var links = [
        for (var i = 1; i <= 2; i++) testBase._linkToConstant('c$i'),
      ];
      expect(
        library.functions.named('f').documentationAsHtml,
        '<p>${links.join(', ')}.</p>',
      );
    });

    // Check that external variables can be referenced, both from their own doc
    // comments and from a doc comment of another element.
    test('test_externalVariable', () async {
      var library = await testBase.bootPackageWithLibrary('''
/// Reference to [v1].
external int v1;

external final int v2;

/// [v1], [v2].
void f() {}
''');
      expect(
        library.properties.named('v1').documentationAsHtml,
        '<p>Reference to ${testBase._linkToVariable('v1')}.</p>',
      );
      var links = [
        for (var i = 1; i <= 2; i++) testBase._linkToVariable('v$i'),
      ];
      expect(
        library.functions.named('f').documentationAsHtml,
        '<p>${links.join(', ')}.</p>',
      );
    });

    // Check that each variable and constant declared in a single declaration
    // can be referenced.
    test('test_multipleVariables', () async {
      var library = await testBase.bootPackageWithLibrary('''
int v1 = 0, v2 = 0;
const c1 = 0, c2 = 0;

/// [v1], [v2], [c1], [c2].
void f() {}
''');
      var links = [
        for (var i = 1; i <= 2; i++) testBase._linkToVariable('v$i'),
        for (var i = 1; i <= 2; i++) testBase._linkToConstant('c$i'),
      ];
      expect(
        library.functions.named('f').documentationAsHtml,
        '<p>${links.join(', ')}.</p>',
      );
    });
  });
}

class _ReferenceableVariablesTest extends Co19TestBase {
  String _linkToVariable(String name) =>
      '<a href="$linkPrefix/$name.html">$name</a>';

  String _linkToConstant(String name) =>
      '<a href="$linkPrefix/$name-constant.html">$name</a>';
}

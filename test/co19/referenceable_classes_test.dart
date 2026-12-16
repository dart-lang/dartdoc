// Copyright (c) 2026, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion A reference in a doc comment (e.g., `[name]`) can link to any
/// Dart element that is visible from the Dart scope of the documented element.
/// ...
/// This includes:
/// ...
/// - Classes (e.g., `[MyClass]`)
/// @author sgrekhov22@gmail.com
library;

import 'package:test/test.dart';

import '../src/utils.dart';
import 'co19_test_base.dart';

void main() {
  // Verifies that classes are referenceable elements, i.e. that a reference
  // `[C]` in a doc comment is resolved to the class `C` and rendered as a link
  // to the documentation page of the class.
  group('ReferenceableClassesTest', () {
    late _ReferenceableClassesTest testBase;

    setUp(() async {
      testBase = _ReferenceableClassesTest();
      await testBase.setUp();
    });

    // Check that a class can be referenced from its own doc comment.
    test('test_fromItself', () async {
      var library = await testBase.bootPackageWithLibrary('''
/// Reference to [C].
class C {}
''');
      expect(
        library.classes.named('C').documentationAsHtml,
        '<p>Reference to ${testBase._linkToC}.</p>',
      );
    });

    // Check that classes with class modifiers can be referenced.
    test('test_classModifiers', () async {
      var library = await testBase.bootPackageWithLibrary('''
abstract class C1 {}
base class C2 {}
final class C3 {}
interface class C4 {}
sealed class C5 {}
abstract base class C6 {}
abstract final class C7 {}
abstract interface class C8 {}

/// [C1], [C2], [C3], [C4], [C5], [C6], [C7], [C8].
void f() {}
''');
      var links = [
        for (var i = 1; i <= 8; i++)
          '<a href="${testBase.linkPrefix}/C$i-class.html">C$i</a>',
      ];
      expect(
        library.functions.named('f').documentationAsHtml,
        '<p>${links.join(', ')}.</p>',
      );
    });

    // Check that a generic class can be referenced by its name.
    test('test_genericClass', () async {
      var library = await testBase.bootPackageWithLibrary('''
class C<T extends num, R> {}

/// Reference to [C].
void f() {}
''');
      expect(
        library.functions.named('f').documentationAsHtml,
        '<p>Reference to ${testBase._linkToC}.</p>',
      );
    });

    // Check that a class declared in the `dart:core` library can be referenced.
    test('test_dartCoreClass', () async {
      var library = await testBase.bootPackageWithLibrary('''
/// Reference to [Object] and [String].
void f() {}
''');
      expect(
        library.functions.named('f').documentationAsHtml,
        '<p>Reference to '
        '<a href="${testBase.dartCoreUrlPrefix}/Object-class.html">Object</a> and '
        '<a href="${testBase.dartCoreUrlPrefix}/String-class.html">String</a>.</p>',
      );
    });
  });
}

class _ReferenceableClassesTest extends Co19TestBase {
  String get _linkToC => '<a href="$linkPrefix/C-class.html">C</a>';
}

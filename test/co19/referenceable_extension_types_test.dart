// Copyright (c) 2026, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion A reference in a doc comment (e.g., `[name]`) can link to any
/// Dart element that is visible from the Dart scope of the documented element.
/// ...
/// This includes:
/// ...
/// - Extension types (e.g., `[MyExtensionType]`)
/// @author sgrekhov22@gmail.com
library;

import 'package:test/test.dart';

import '../src/utils.dart';
import 'co19_test_base.dart';

void main() {
  // Verifies that extension types are referenceable elements, i.e. that a
  // reference `[ET]` in a doc comment is resolved to the extension type `ET`
  // and rendered as a link to the documentation page of the extension type.
  group('ReferenceableExtensionTypesTest', () {
    late _ReferenceableExtensionTypesTest testBase;

    setUp(() async {
      testBase = _ReferenceableExtensionTypesTest();
      await testBase.setUp();
    });

    // Check that an extension type can be referenced from its own doc comment.
    test('test_fromItself', () async {
      var library = await testBase.bootPackageWithLibrary('''
/// Reference to [ET].
extension type ET(int _) {}
''');
      expect(
        library.extensionTypes.named('ET').documentationAsHtml,
        '<p>Reference to ${testBase._linkToET}.</p>',
      );
    });

    // Check that extension types with different representation types,
    // `const` and named primary constructors, and `implements` clauses can be
    // referenced.
    test('test_extensionTypeDeclarations', () async {
      var library = await testBase.bootPackageWithLibrary('''
class C {}

extension type ET1(C _) {}
extension type ET2(int? _) {}
extension type ET3(List<int> _) {}
extension type ET4(void Function(int) _) {}
extension type ET5((int, {String s}) _) {}
extension type const ET6(int _) {}
extension type ET7.named(int _) {}
extension type ET8(int _) implements int {}
extension type ET9(int _) implements ET8, num {}

/// [ET1], [ET2], [ET3], [ET4], [ET5], [ET6], [ET7], [ET8], [ET9].
void f() {}
''');
      var links = [
        for (var i = 1; i <= 9; i++)
          '<a href="${testBase.linkPrefix}/ET$i-extension-type.html">ET$i</a>',
      ];
      expect(
        library.functions.named('f').documentationAsHtml,
        '<p>${links.join(', ')}.</p>',
      );
    });

    // Check that a generic extension type can be referenced by its name.
    test('test_genericExtensionType', () async {
      var library = await testBase.bootPackageWithLibrary('''
extension type ET<T extends num, R>(Map<T, R> _) {}

/// Reference to [ET].
void f() {}
''');
      expect(
        library.functions.named('f').documentationAsHtml,
        '<p>Reference to ${testBase._linkToET}.</p>',
      );
    });
  });
}

class _ReferenceableExtensionTypesTest extends Co19TestBase {
  String get _linkToET => '<a href="$linkPrefix/ET-extension-type.html">ET</a>';
}

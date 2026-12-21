// Copyright (c) 2026, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion A reference in a doc comment (e.g., `[name]`) can link to any
/// Dart element that is visible from the Dart scope of the documented element.
/// ...
/// This includes:
/// ...
/// - Named extensions (e.g., `[MyExtension]`)
/// @author sgrekhov22@gmail.com
library;

import 'package:test/test.dart';

import '../src/utils.dart';
import 'co19_test_base.dart';

void main() {
  // Verifies that named extensions are referenceable elements, i.e. that a
  // reference `[Ext]` in a doc comment is resolved to the extension `Ext` and
  // rendered as a link to the documentation page of the extension.
  group('ReferenceableExtensionsTest', () {
    late _ReferenceableExtensionsTest testBase;

    setUp(() async {
      testBase = _ReferenceableExtensionsTest();
      await testBase.setUp();
    });

    // Check that an extension can be referenced from its own doc comment.
    test('test_fromItself', () async {
      var library = await testBase.bootPackageWithLibrary('''
/// Reference to [Ext].
extension Ext on int {}
''');
      expect(
        library.extensions.named('Ext').documentationAsHtml,
        '<p>Reference to ${testBase._linkToExt}.</p>',
      );
    });

    // Check that extensions on different kinds of types can be referenced.
    test('test_extensionOnTypes', () async {
      var library = await testBase.bootPackageWithLibrary('''
class C {}
mixin M {}
enum E { e0 }
extension type ET(int _) {}

extension Ext1 on C {}
extension Ext2 on M {}
extension Ext3 on E {}
extension Ext4 on ET {}
extension Ext5 on int? {}
extension Ext6 on List<int> {}
extension Ext7 on void Function(int) {}
extension Ext8 on (int, {String s}) {}
extension Ext9 on Never {}
extension Ext10 on dynamic {}

/// [Ext1], [Ext2], [Ext3], [Ext4], [Ext5], [Ext6], [Ext7], [Ext8], [Ext9], [Ext10].
void f() {}
''');
      var links = [
        for (var i = 1; i <= 10; i++)
          '<a href="${testBase.linkPrefix}/Ext$i.html">Ext$i</a>',
      ];
      expect(
        library.functions.named('f').documentationAsHtml,
        '<p>${links.join(', ')}.</p>',
      );
    });

    // Check that a generic extension can be referenced by its name.
    test('test_genericExtension', () async {
      var library = await testBase.bootPackageWithLibrary('''
extension Ext<T extends num, R> on Map<T, R> {}

/// Reference to [Ext].
void f() {}
''');
      expect(
        library.functions.named('f').documentationAsHtml,
        '<p>Reference to ${testBase._linkToExt}.</p>',
      );
    });
  });
}

class _ReferenceableExtensionsTest extends Co19TestBase {
  String get _linkToExt => '<a href="$linkPrefix/Ext.html">Ext</a>';
}

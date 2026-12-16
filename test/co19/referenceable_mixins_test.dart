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

import '../src/utils.dart';
import 'co19_test_base.dart';

void main() {
  // Verifies that mixins are referenceable elements, i.e. that a reference `[M]`
  // in a doc comment is resolved to the mixin `M` and rendered as a link to the
  // documentation page of the mixin.
  group('ReferenceableMixinsTest', () {
    late _ReferenceableMixinsTest testBase;

    setUp(() async {
      testBase = _ReferenceableMixinsTest();
      await testBase.setUp();
    });

    // Check that a mixin can be referenced from its own doc comment.
    test('test_fromItself', () async {
      var library = await testBase.bootPackageWithLibrary('''
/// Reference to [M].
mixin M {}
''');
      expect(
        library.mixins.named('M').documentationAsHtml,
        '<p>Reference to ${testBase._linkToM}.</p>',
      );
    });

    // Check that mixins with the `base` modifier and with `on` and `implements`
    // clauses can be referenced.
    test('test_mixinModifiersAndClauses', () async {
      var library = await testBase.bootPackageWithLibrary('''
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
          '<a href="${testBase.linkPrefix}/M$i-mixin.html">M$i</a>',
      ];
      expect(
        library.functions.named('f').documentationAsHtml,
        '<p>${links.join(', ')}.</p>',
      );
    });

    // Check that a generic mixin can be referenced by its name.
    test('test_genericMixin', () async {
      var library = await testBase.bootPackageWithLibrary('''
mixin M<T extends num, R> {}

/// Reference to [M].
void f() {}
''');
      expect(
        library.functions.named('f').documentationAsHtml,
        '<p>Reference to ${testBase._linkToM}.</p>',
      );
    });
  });
}

class _ReferenceableMixinsTest extends Co19TestBase {
  String get _linkToM => '<a href="$linkPrefix/M-mixin.html">M</a>';
}

// Copyright (c) 2026, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

import 'package:path/path.dart' as path;
import 'package:test/test.dart';

import 'template_test_base.dart';

void main() {
  group('MixinTest', () {
    late TemplateTestBase testBase;

    setUp(() async {
      testBase = TemplateTestBase(
        packageName: 'mixin_test',
        libraryName: 'mixin',
      );
      await testBase.setUp();
    });

    test('test_inheritedFromSuperclassConstraint', () async {
      await testBase.createPackageWithLibrary('''
class Base {
  /// The m.
  void m() {}
}

mixin M on Base {}
''');
      // The mixin's page links to the page of the declaring class, and no
      // separate page is written for the member on the mixin.
      var mixinPage = testBase.readLines(['lib', 'M-mixin.html']).join('\n');
      expect(mixinPage, contains('href="../lib/Base/m.html"'));
      expect(mixinPage, isNot(contains('href="../lib/M/m.html"')));
      var copy = testBase.resourceProvider.getFile(
        path.join(testBase.packagePath, 'doc', 'lib', 'M', 'm.html'),
      );
      expect(copy.exists, isFalse);
      var objectCopy = testBase.resourceProvider.getFile(
        path.join(testBase.packagePath, 'doc', 'lib', 'M', 'toString.html'),
      );
      expect(objectCopy.exists, isFalse);
    });
  });
}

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
      // page is written for a member on the mixin.
      var mixinPage = testBase.readLines(['lib', 'M-mixin.html']).join('\n');
      expect(mixinPage, contains('href="../lib/Base/m.html"'));
      expect(mixinPage, isNot(contains('href="../lib/M/')));
      var memberPages = testBase.resourceProvider.getFolder(
        path.join(testBase.packagePath, 'doc', 'lib', 'M'),
      );
      expect(memberPages.exists, isFalse);
    });

    test('test_inheritedFromObject', () async {
      // With links to the SDK docs, `Object` has a page.
      await testBase.createPackageWithLibrary(
        '''
mixin M {}
''',
        additionalArguments: ['--link-to-remote'],
      );
      // `Object` is the superclass constraint of a mixin that declares none.
      var mixinPage = testBase.readLines(['lib', 'M-mixin.html']).join('\n');
      expect(mixinPage, contains('/dart-core/Object/toString.html"'));
      expect(mixinPage, isNot(contains('href="../lib/M/')));
      var memberPages = testBase.resourceProvider.getFolder(
        path.join(testBase.packagePath, 'doc', 'lib', 'M'),
      );
      expect(memberPages.exists, isFalse);
    });
  });
}

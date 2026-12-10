// Copyright (c) 2023, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

import 'package:test/test.dart';

import 'dartdoc_test_base.dart';
import 'src/utils.dart';

void main() {
  if (extensionTypesAllowed) {
    group('ExtensionTypesTest', () {
      late DartdocTestBase testBase;

      setUp(() async {
        testBase = DartdocTestBase(libraryName: 'extension_types');
        await testBase.setUp();
      });

      // TODO(srawlins): Test superinterfaces, references to members which exist via
      // `implements`, references to primary constructor.
      test('test_extensionTypeHasReference', () async {
        var library = await testBase.bootPackageWithLibrary('''
/// Doc referring to [C].
extension type ET<T extends num>(int it) implements num {
  void m() {}
}

class C {}
''');

        var et = library.extensionTypes.named('ET');
        expect(et.fullyQualifiedName, 'extension_types.ET');
        expect(
          et.documentationAsHtml,
          '<p>Doc referring to '
          '<a href="${testBase.placeholder}extension_types/C-class.html">C</a>.</p>',
        );
      });

      test('test_extensionTypeMemberHasReference', () async {
        var library = await testBase.bootPackageWithLibrary('''
extension type ET(int it) {
  /// Doc referring to [C].
  void m() {}
}

class C {}
''');

        var et = library.extensionTypes.named('ET');
        expect(et.fullyQualifiedName, 'extension_types.ET');
        expect(
          et.instanceMethods.named('m').documentationAsHtml,
          '<p>Doc referring to '
          '<a href="${testBase.placeholder}extension_types/C-class.html">C</a>.</p>',
        );
      });

      test('test_member_isNotOverride', () async {
        var library = await testBase.bootPackageWithLibrary('''
abstract class MyInterface {
  void m();
  int get sign;
}
extension type ET(int it) implements MyInterface {
  void m() {}
  int get sign => 1;
}
''');

        var et = library.extensionTypes.named('ET');
        var m = et.instanceMethods.named('m');
        expect(m.isOverride, isFalse);

        var sign = et.instanceFields.named('sign');
        expect(sign.isOverride, isFalse);
      });

      test('test_referenceToExtensionType', () async {
        var library = await testBase.bootPackageWithLibrary('''
extension type ET(int it) {
  void m() {}
}

/// Doc referring to [ET].
class C {}
''');

        expect(
          library.classes.named('C').documentationAsHtml,
          '<p>Doc referring to '
          '<a href="${testBase.placeholder}extension_types/ET-extension-type.html">ET</a>.</p>',
        );
      });

      failingTest(
        'test_referenceToExtensionTypeConstructor',
        reason: 'Not implemented yet',
        () async {
          var library = await testBase.bootPackageWithLibrary('''
extension type ET(int it) {
  ET.named(int it);
}

/// Doc referring to [ET.new] and [Et.named].
class C {}
''');

          expect(
            library.classes.named('C').documentationAsHtml,
            '<p>Doc referring to '
            '<a href="${testBase.placeholder}extension_types/ET/named.html">ET.named</a>.</p>',
          );
        },
      );

      test('test_referenceToExtensionTypeMember', () async {
        var library = await testBase.bootPackageWithLibrary('''
extension type ET(int it) {
  void m() {}
}

/// Doc referring to [ET.m].
class C {}
''');

        expect(
          library.classes.named('C').documentationAsHtml,
          '<p>Doc referring to '
          '<a href="${testBase.placeholder}extension_types/ET/m.html">ET.m</a>.</p>',
        );
      });
    });
  }
}

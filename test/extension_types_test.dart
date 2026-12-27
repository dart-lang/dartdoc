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
      // `implements`.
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

      test('test_referenceToExtensionTypeConstructor', () async {
        var library = await testBase.bootPackageWithLibrary('''
extension type ET(int it) {
  ET.named(this.it);
}

/// Doc referring to [ET.named].
class C {}
''');

        expect(
          library.classes.named('C').documentationAsHtml,
          '<p>Doc referring to '
          '<a href="${testBase.placeholder}extension_types/ET/ET.named.html">ET.named</a>.</p>',
        );
      });

      test('test_referenceToExtensionTypeConstructor_unnamed', () async {
        var library = await testBase.bootPackageWithLibrary('''
extension type ET(int it) {}

/// Doc referring to [ET()] and [ET.new].
class C {}
''');

        expect(
          library.classes.named('C').documentationAsHtml,
          '<p>Doc referring to '
          '<a href="${testBase.placeholder}extension_types/ET/ET.html">ET()</a> and '
          '<a href="${testBase.placeholder}extension_types/ET/ET.html">ET.new</a>.</p>',
        );
      });

      test('test_referenceToExtensionTypeConstructor_sameNameInRepresentationType', () async {
        var library = await testBase.bootPackageWithLibrary('''
class R {
  R();
  R.named();
}

extension type ET(R it) {
  ET.named(this.it);
}

/// Doc referring to [ET], [ET.named] and [ET.new].
class C {}
''');

        expect(
          library.classes.named('C').documentationAsHtml,
          '<p>Doc referring to '
          '<a href="${testBase.placeholder}extension_types/ET-extension-type.html">ET</a>, '
          '<a href="${testBase.placeholder}extension_types/ET/ET.named.html">ET.named</a> and '
          '<a href="${testBase.placeholder}extension_types/ET/ET.html">ET.new</a>.</p>',
        );
      });

      test(
        'test_referenceToExtensionTypeConstructor_onlyInRepresentationType',
        () async {
          var library = await testBase.bootPackageWithLibrary('''
class R {
  R.named();
}

extension type ET(R it) {}

/// Doc referring to [ET.named].
class C {}
''');

          expect(
            library.classes.named('C').documentationAsHtml,
            '<p>Doc referring to <code>ET.named</code>.</p>',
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

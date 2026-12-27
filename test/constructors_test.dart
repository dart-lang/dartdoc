// Copyright (c) 2024, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

import 'package:test/test.dart';

import 'dartdoc_test_base.dart';
import 'src/utils.dart';

void main() {
  group('ConstructorsTest', () {
    late DartdocTestBase testBase;

    setUp(() async {
      testBase = DartdocTestBase(libraryName: 'constructors');
      await testBase.setUp();
    });

    test('test_classIsAbstractFinal_factory', () async {
      var library = await testBase.bootPackageWithLibrary('''
abstract final class C {
  /// Constructor.
  factory C() => throw 'Nope';
}
''');
      var c = library.classes.named('C').constructors.first;
      expect(c.name, equals('C.new'));
      expect(c.fullyQualifiedName, 'constructors.C.new');
      expect(c.isPublic, isTrue);
      expect(c.documentationAsHtml, '<p>Constructor.</p>');
    });

    test('test_classIsAbstractFinal_unnamed', () async {
      var library = await testBase.bootPackageWithLibrary('''
abstract final class C {
  /// Constructor.
  C();
}
''');
      var c = library.classes.named('C').constructors.first;
      expect(c.name, equals('C.new'));
      expect(c.fullyQualifiedName, 'constructors.C.new');
      expect(c.isPublic, isFalse);
      expect(c.documentationAsHtml, '<p>Constructor.</p>');
    });

    test('test_classIsAbstractInterface_unnamed', () async {
      var library = await testBase.bootPackageWithLibrary('''
abstract interface class C {
  /// Constructor.
  C();
}
''');
      var c = library.classes.named('C').constructors.first;
      expect(c.name, equals('C.new'));
      expect(c.fullyQualifiedName, 'constructors.C.new');
      expect(c.isPublic, isFalse);
      expect(c.documentationAsHtml, '<p>Constructor.</p>');
    });

    test('test_classIsPrivate_named', () async {
      var library = await testBase.bootPackageWithLibrary('''
class C {
  /// Constructor.
  C._();
}
''');
      var c = library.classes.named('C').constructors.first;
      expect(c.name, equals('C._'));
      expect(c.fullyQualifiedName, 'constructors.C._');
      expect(c.isPublic, isFalse);
      expect(c.documentationAsHtml, '<p>Constructor.</p>');
    });

    test('test_classIsPrivate_unnamed', () async {
      var library = await testBase.bootPackageWithLibrary('''
class _C {
  /// Constructor.
  _C();
}
''');
      var c = library.classes.named('_C').constructors.first;
      expect(c.name, equals('_C.new'));
      expect(c.isPublic, isFalse);
      expect(c.documentationAsHtml, '<p>Constructor.</p>');
    });

    test('test_classIsPublic_default', () async {
      var library = await testBase.bootPackageWithLibrary('''
class C {}
''');
      var c = library.classes.named('C').constructors.first;
      expect(c.name, equals('C.new'));
      expect(c.isPublic, isTrue);
      expect(c.documentationAsHtml, '');
    });

    test('test_classIsPublic_named', () async {
      var library = await testBase.bootPackageWithLibrary('''
class C {
  /// Constructor.
  C.named();
}
''');
      var c = library.classes.named('C').constructors.first;
      expect(c.name, equals('C.named'));
      expect(c.fullyQualifiedName, 'constructors.C.named');
      expect(c.isPublic, isTrue);
      expect(c.documentationAsHtml, '<p>Constructor.</p>');
    });

    test('test_classIsPublic_unnamed', () async {
      var library = await testBase.bootPackageWithLibrary('''
class C {
  /// Constructor.
  C();
}
''');
      var c = library.classes.named('C').constructors.first;
      expect(c.name, equals('C.new'));
      expect(c.isPublic, isTrue);
      expect(c.documentationAsHtml, '<p>Constructor.</p>');
    });

    test('test_classIsPublic_unnamed_explicitNew', () async {
      var library = await testBase.bootPackageWithLibrary('''
class C {
  /// Constructor.
  C.new();
}
''');
      var c = library.classes.named('C').constructors.first;
      expect(c.name, equals('C.new'));
      expect(c.fullyQualifiedName, 'constructors.C.new');
      expect(c.isPublic, isTrue);
      expect(c.documentationAsHtml, '<p>Constructor.</p>');
    });

    test('test_classIsSealed_unnamed', () async {
      var library = await testBase.bootPackageWithLibrary('''
sealed class C {
  /// Constructor.
  C();
}
''');
      var c = library.classes.named('C').constructors.first;
      expect(c.name, equals('C.new'));
      expect(c.isPublic, isFalse);
      expect(c.documentationAsHtml, '<p>Constructor.</p>');
    });

    test('test_enum_named', () async {
      var library = await testBase.bootPackageWithLibrary('''
enum E {
  one.named(), two.named();
  /// Constructor.
  const E.named();
}
''');
      var e = library.enums.named('E').constructors.first;
      expect(e.name, equals('E.named'));
      expect(e.fullyQualifiedName, 'constructors.E.named');
      expect(e.isPublic, isFalse);
      expect(e.documentationAsHtml, '<p>Constructor.</p>');
    });

    test('test_enum_unnamed', () async {
      var library = await testBase.bootPackageWithLibrary('''
enum E {
  one(), two();
  /// Constructor.
  const E();
}
''');
      var e = library.enums.named('E').constructors.first;
      expect(e.name, equals('E.new'));
      expect(e.fullyQualifiedName, 'constructors.E.new');
      expect(e.isPublic, isFalse);
      expect(e.documentationAsHtml, '<p>Constructor.</p>');
    });

    test('test_extensionType_named', () async {
      var library = await testBase.bootPackageWithLibrary('''
extension type ET(int it) {
  /// Constructor.
  ET.named(this.it);
}
''');
      var etNamed = library.extensionTypes
          .named('ET')
          .constructors
          .named('ET.named');
      expect(etNamed.fullyQualifiedName, 'constructors.ET.named');
      expect(etNamed.isPublic, isTrue);
      expect(etNamed.documentationAsHtml, '<p>Constructor.</p>');
    });

    test('test_extensionType_primaryNamed', () async {
      var library = await testBase.bootPackageWithLibrary('''
extension type ET.named(int it) {}
''');
      var etNamed = library.extensionTypes
          .named('ET')
          .constructors
          .named('ET.named');
      expect(etNamed.fullyQualifiedName, 'constructors.ET.named');
      expect(etNamed.isPublic, isTrue);
    });

    test('test_extensionType_primaryUnnamed', () async {
      var library = await testBase.bootPackageWithLibrary('''
extension type ET(int it) {}
''');
      var et = library.extensionTypes.named('ET').constructors.named('ET.new');
      expect(et.fullyQualifiedName, 'constructors.ET.new');
      expect(et.isPublic, isTrue);
    });

    test('test_extensionType_unnamed', () async {
      var library = await testBase.bootPackageWithLibrary('''
extension type ET.named(int it) {
  /// Constructor.
  ET(this.it);
}
''');
      var etNamed = library.extensionTypes
          .named('ET')
          .constructors
          .named('ET.new');
      expect(etNamed.fullyQualifiedName, 'constructors.ET.new');
      expect(etNamed.isPublic, isTrue);
      expect(etNamed.documentationAsHtml, '<p>Constructor.</p>');
    });

    test('test_referenceToItself_extensionType', () async {
      var library = await testBase.bootPackageWithLibrary('''
extension type ET(int it) {
  /// Refers to [ET.named].
  ET.named(this.it);
}
''');
      var et = library.extensionTypes
          .named('ET')
          .constructors
          .named('ET.named');
      expect(et.documentationAsHtml, contains('ET.named'));
    });

    test('test_referenceToItself_named', () async {
      var library = await testBase.bootPackageWithLibrary('''
class C {
  /// Refers to [C.named].
  C.named();
}
''');
      var c = library.classes.named('C').constructors.first;
      expect(
        c.documentationAsHtml,
        '<p>Refers to '
        '<a href="${testBase.linkPrefix}/C/C.named.html">C.named</a>.</p>',
      );
    });

    // Without parentheses, a reference that matches both a constructor and
    // another member refers to the other member.
    test('test_referenceToItself_sameNameAsField', () async {
      var library = await testBase.bootPackageWithLibrary('''
class C {
  /// Refers to [C.size].
  C.size(this.size);

  final int size;
}
''');
      var c = library.classes.named('C').constructors.first;
      expect(
        c.documentationAsHtml,
        '<p>Refers to '
        '<a href="${testBase.linkPrefix}/C/size.html">C.size</a>.</p>',
      );
    });

    test('test_referenceToItself_sameNameAsMethod', () async {
      var library = await testBase.bootPackageWithLibrary('''
class C {
  /// Refers to [C.open].
  factory C.open() => throw 'Nope';

  void open() {}
}
''');
      var c = library.classes.named('C').constructors.first;
      expect(
        c.documentationAsHtml,
        '<p>Refers to '
        '<a href="${testBase.linkPrefix}/C/open.html">C.open</a>.</p>',
      );
    });
  });
}

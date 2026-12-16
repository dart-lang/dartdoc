// Copyright (c) 2023, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

import 'package:test/test.dart';

import '../src/utils.dart';
import 'template_test_base.dart';

void main() {
  group('ExtensionTypeTest', () {
    late TemplateTestBase testBase;

    setUp(() async {
      testBase = TemplateTestBase(
        packageName: 'extension_type_test',
        libraryName: 'extension_type',
      );
      await testBase.setUp();
    });

    test('test_extensionNameWithGenerics', () async {
      await testBase.createPackageWithLibrary('''
extension type One<E>(List<E> it) {}
''');
      var htmlLines = testBase.readLines(['lib', 'One-extension-type.html']);

      htmlLines.expectMainContentContainsAllInOrder([
        matches(
          '<span class="kind-class">One&lt;<wbr>'
          '<span class="type-parameter">E</span>&gt;</span>',
        ),
      ]);
    });

    test('test_primaryConstructorPage', () async {
      await testBase.createPackageWithLibrary('''
extension type One<E>(List<E> it) {}
''');
      var htmlLines = testBase.readLines(['lib', 'One', 'One.html']);

      htmlLines.expectMainContentContainsAllInOrder([
        matches(
          '<span class="kind-constructor">One&lt;<wbr>'
          '<span class="type-parameter">E</span>&gt;</span> constructor',
        ),
      ]);
    });

    test('test_namedConstructorPage', () async {
      await testBase.createPackageWithLibrary('''
extension type One<E>(List<E> it) {
  One.named(this.e);
}
''');
      var htmlLines = testBase.readLines(['lib', 'One', 'One.named.html']);

      htmlLines.expectMainContentContainsAllInOrder([
        matches(
          '<span class="kind-constructor">One&lt;<wbr>'
          '<span class="type-parameter">E</span>&gt;.named</span> constructor',
        ),
      ]);
    });

    test('test_representationType_class', () async {
      await testBase.createPackageWithLibrary('''
class Foo<E> {}
extension type One<E>(Foo<E> it) {}
''');
      var htmlLines = testBase.readLines(['lib', 'One-extension-type.html']);

      htmlLines.expectMainContentContainsAllInOrder([
        matches('<dt>on</dt>'),
        matches(
          '<a href="../lib/Foo-class.html">Foo</a>'
          '<span class="signature">&lt;<wbr>'
          '<span class="type-parameter">E</span>&gt;</span>',
        ),
      ]);
    });

    test('test_representationType_extensionType', () async {
      await testBase.createPackageWithLibrary('''
extension type One(int one) {}
extension type Two(One two) {}
''');
      var htmlLines = testBase.readLines(['lib', 'Two-extension-type.html']);

      htmlLines.expectMainContentContainsAllInOrder([
        matches('<dt>on</dt>'),
        matches('<a href="../lib/One-extension-type.html">One</a>'),
      ]);
    });

    test('test_classInterfaces', () async {
      await testBase.createPackageWithLibrary('''
class Base<E> {}
class Foo<E> implements Base<E> {}
extension type One<E>(Foo<E> it) implements Base<E> {}
''');
      var htmlLines = testBase.readLines(['lib', 'One-extension-type.html']);

      htmlLines.expectMainContentContainsAllInOrder([
        matches('<dt>Implemented types</dt>'),
        matches(
          '<a href="../lib/Base-class.html">Base</a>'
          '<span class="signature">&lt;<wbr>'
          '<span class="type-parameter">E</span>&gt;</span>',
        ),
      ]);
    });

    test('test_extensionTypeInterfaces', () async {
      await testBase.createPackageWithLibrary('''
extension type One<E>(List<E> it) {}
extension type Two(List<int> it) implements One<int> {}
''');
      var htmlLines = testBase.readLines(['lib', 'Two-extension-type.html']);

      htmlLines.expectMainContentContainsAllInOrder([
        matches('<dt>Implemented types</dt>'),
        matches(
          '<a href="../lib/One-extension-type.html">One</a>'
          '<span class="signature">&lt;<wbr>'
          '<span class="type-parameter">int</span>&gt;</span>',
        ),
      ]);
    });

    test('test_implementers', () async {
      await testBase.createPackageWithLibrary('''
extension type One<E>(List<E> it) {}
extension type Two(List<int> it) implements One<int> {}
''');
      var htmlLines = testBase.readLines(['lib', 'One-extension-type.html']);

      htmlLines.expectMainContentContainsAllInOrder([
        matches('<dt>Implementers</dt>'),
        matches('<dd><ul class="comma-separated clazz-relationships">'),
        matches('<li><a href="../lib/Two-extension-type.html">Two</a></li>'),
        matches('</ul></dd>'),
      ]);
    });

    test('test_availableExtensions', () async {
      await testBase.createPackageWithLibrary('''
extension type One(int it) {}
extension E on One {}
''');
      var htmlLines = testBase.readLines(['lib', 'One-extension-type.html']);

      htmlLines.expectMainContentContainsAllInOrder([
        matches('<dt>Available extensions</dt>'),
        matches('<dd><ul class="comma-separated clazz-relationships">'),
        matches('<li><a href="../lib/E.html">E</a></li>'),
        matches('</ul></dd>'),
      ]);
    });

    test('test_constructors', () async {
      await testBase.createPackageWithLibrary('''
extension type One(int it) {
  /// A named constructor.
  One.named(this.it);
}
''');
      var htmlLines = testBase.readLines(['lib', 'One-extension-type.html']);

      htmlLines.expectMainContentContainsAllInOrder([
        matches('<h2>Constructors</h2>'),
        matches('<a href="../lib/One/One.html">One</a>'),
        matches('<a href="../lib/One/One.named.html">One.named</a>'),
        matches('A named constructor.'),
      ]);
    });

    test('test_staticMethods', () async {
      await testBase.createPackageWithLibrary('''
extension type One(int it) {
  /// A static method.
  static void s1() {}
}
''');
      var htmlLines = testBase.readLines(['lib', 'One-extension-type.html']);

      htmlLines.expectMainContentContainsAllInOrder([
        matches('<h2>Static Methods</h2>'),
        matches('<a href="../lib/One/s1.html">s1</a>'),
        matches('A static method.'),
      ]);
    });

    test('test_staticFields', () async {
      await testBase.createPackageWithLibrary('''
extension type One(int it) {
  /// A static field.
  static final int sf1 = 2;
}
''');
      var htmlLines = testBase.readLines(['lib', 'One-extension-type.html']);

      htmlLines.expectMainContentContainsAllInOrder([
        matches('<h2>Static Properties</h2>'),
        matches('<a href="../lib/One/sf1.html">sf1</a>'),
        matches('A static field.'),
      ]);
    });

    test('test_staticGetterSetterPairs', () async {
      await testBase.createPackageWithLibrary('''
extension type One(int it) {
  /// A static getter.
  static int get gs1 => 3;

  /// A static setter.
  static void set gs1(int value) {}
}
''');
      var htmlLines = testBase.readLines(['lib', 'One-extension-type.html']);

      htmlLines.expectMainContentContainsAllInOrder([
        matches('<h2>Static Properties</h2>'),
        matches('<a href="../lib/One/gs1.html">gs1</a>'),
        matches('A static getter.'),
      ]);
    });

    test('test_constants', () async {
      await testBase.createPackageWithLibrary('''
extension type One(int it) {
  /// A constant.
  static const c1 = 1;
}
''');
      var htmlLines = testBase.readLines(['lib', 'One-extension-type.html']);

      htmlLines.expectMainContentContainsAllInOrder([
        matches('<h2>Constants</h2>'),
        matches('<a href="../lib/One/c1-constant.html">c1</a>'),
        matches('A constant.'),
      ]);
    });

    test('test_representationField', () async {
      await testBase.createPackageWithLibrary('''
extension type One(int it) {}
''');
      var htmlLines = testBase.readLines(['lib', 'One-extension-type.html']);

      htmlLines.expectMainContentContainsAllInOrder([
        matches('<h2>Properties</h2>'),
        matches('<a href="../lib/One/it.html">it</a>'),
      ]);
    });

    test('test_inheritedRepresentationField', () async {
      await testBase.createPackageWithLibrary('''
extension type One(int one) {}
extension type Two(int two) implements One {}
''');
      var htmlLines = testBase.readLines(['lib', 'Two-extension-type.html']);

      htmlLines.expectMainContentContainsAllInOrder([
        matches('<h2>Properties</h2>'),
        matches('<a href="../lib/One/one.html">one</a>'),
      ]);
    });

    test('test_inheritedGetters', () async {
      await testBase.createPackageWithLibrary('''
class Base {
  int get field1 => 1;
}
class Foo extends Base {}
extension type One(int one) implements Base {}
''');
      var htmlLines = testBase.readLines(['lib', 'One-extension-type.html']);

      htmlLines.expectMainContentContainsAllInOrder([
        matches('<h2>Properties</h2>'),
        matches('<a href="../lib/Base/field1.html">field1</a>'),
      ]);
    });

    test('test_instanceMethods', () async {
      await testBase.createPackageWithLibrary('''
extension type One(int it) {
  /// An instance method.
  void m1() {}
}
''');
      var htmlLines = testBase.readLines(['lib', 'One-extension-type.html']);

      htmlLines.expectMainContentContainsAllInOrder([
        matches('<h2>Methods</h2>'),
        matches('<dt id="m1" class="callable">'),
        matches('<a href="../lib/One/m1.html">m1</a>'),
        matches('An instance method.'),
      ]);
    });

    test('test_methodsInheritedFromClassSuperInterface', () async {
      await testBase.createPackageWithLibrary('''
class Base {
  void m2() {}
}
class Foo extends Base {}
extension type One(int it) implements Base {}
''');
      var htmlLines = testBase.readLines(['lib', 'One-extension-type.html']);

      htmlLines.expectMainContentContainsAllInOrder([
        matches('<h2>Methods</h2>'),
        matches('<dt id="m2" class="callable inherited">'),
        matches('<a href="../lib/Base/m2.html">m2</a>'),
      ]);
    });

    test('test_methodsInheritedFromAnExtensionTypeSuperInterface', () async {
      await testBase.createPackageWithLibrary('''
extension type One(int one) {
  void m1() {}
}
extension type Two(int two) implements One {}
''');
      var htmlLines = testBase.readLines(['lib', 'Two-extension-type.html']);

      htmlLines.expectMainContentContainsAllInOrder([
        matches('<h2>Methods</h2>'),
        matches('<dt id="m1" class="callable inherited">'),
        matches('<a href="../lib/One/m1.html">m1</a>'),
      ]);
    });

    test('test_operators', () async {
      await testBase.createPackageWithLibrary('''
extension type One(int one) {
  /// An operator.
  bool operator >(E other) => false;
}
''');
      var htmlLines = testBase.readLines(['lib', 'One-extension-type.html']);

      htmlLines.expectMainContentContainsAllInOrder([
        matches('<h2>Operators</h2>'),
        matches('<a href="../lib/One/operator_greater.html">operator ></a>'),
        matches('An operator.'),
      ]);
    });

    test('test_inheritedOperators', () async {
      await testBase.createPackageWithLibrary('''
extension type One(int one) {
  /// An operator.
  bool operator >(E other) => false;
}
extension type Two(int two) implements One {}
''');
      var htmlLines = testBase.readLines(['lib', 'Two-extension-type.html']);

      htmlLines.expectMainContentContainsAllInOrder([
        matches('<h2>Operators</h2>'),
        matches('<a href="../lib/One/operator_greater.html">operator ></a>'),
        matches('An operator.'),
      ]);
    });

    test('test_sidebar_methods', () async {
      await testBase.createPackageWithLibrary('''
extension type One(int it) {
  void m1() {}
}
''');
      var htmlLines = testBase.readLines([
        'lib',
        'One-extension-type-sidebar.html',
      ]);

      expect(
        htmlLines,
        containsAllInOrder([
          matches(
            '<a href="lib/One-extension-type.html#instance-methods">'
            'Methods</a>',
          ),
          matches('<a href="lib/One/m1.html">m1</a>'),
        ]),
      );
    });

    test('test_sidebar_operators', () async {
      await testBase.createPackageWithLibrary('''
extension type One(int it) {
  bool operator >(E other) => false;
}
''');
      var htmlLines = testBase.readLines([
        'lib',
        'One-extension-type-sidebar.html',
      ]);

      expect(
        htmlLines,
        containsAllInOrder([
          matches(
            '<a href="lib/One-extension-type.html#operators">Operators</a>',
          ),
          matches('<a href="lib/One/operator_greater.html">operator ></a>'),
        ]),
      );
    });

    test('test_sidebar_staticProperties', () async {
      await testBase.createPackageWithLibrary('''
extension type One(int it) {
  static final int sf1 = 2;

  static int get gs1 => 3;

  static void set gs1(int value) {}
}
''');
      var htmlLines = testBase.readLines([
        'lib',
        'One-extension-type-sidebar.html',
      ]);

      expect(
        htmlLines,
        containsAllInOrder([
          matches(
            '<a href="lib/One-extension-type.html#static-properties">'
            'Static properties</a>',
          ),
          matches('<a href="lib/One/gs1.html">gs1</a>'),
          matches('<a href="lib/One/sf1.html">sf1</a>'),
        ]),
      );
    });

    test('test_sidebar_staticMethods', () async {
      await testBase.createPackageWithLibrary('''
extension type One(int it) {
  static void s1() {}
}
''');
      var htmlLines = testBase.readLines([
        'lib',
        'One-extension-type-sidebar.html',
      ]);

      expect(
        htmlLines,
        containsAllInOrder([
          matches(
            '<a href="lib/One-extension-type.html#static-methods">'
            'Static methods</a>',
          ),
          matches('<a href="lib/One/s1.html">s1</a>'),
        ]),
      );
    });
  });
}

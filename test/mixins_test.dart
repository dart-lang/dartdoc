// Copyright (c) 2026, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

import 'package:test/test.dart';

import 'dartdoc_test_base.dart';
import 'src/utils.dart';

void main() {
  group('MixinsTest', () {
    late DartdocTestBase testBase;

    setUp(() async {
      testBase = DartdocTestBase(libraryName: 'mixins');
      await testBase.setUp();
    });

    test('test_inheritedFromSuperclassConstraint', () async {
      var library = await testBase.bootPackageWithLibrary('''
class Base {
  void m() {}
}

mixin M on Base {}
''');
      var m = library.mixins.named('M').instanceMethods.named('m');
      // As for a class that extends `Base`, `m` is documented on `Base`.
      expect(m.isInherited, isTrue);
      expect(m.canonicalEnclosingContainer, library.classes.named('Base'));
      expect(m.isCanonical, isFalse);
      expect(m.href, contains('Base/m.html'));
    });

    test('test_inheritedFromSuperclassOfSuperclassConstraint', () async {
      var library = await testBase.bootPackageWithLibrary('''
class Root {
  void m() {}
}

class Base extends Root {}

mixin M on Base {}
''');
      var m = library.mixins.named('M').instanceMethods.named('m');
      expect(m.canonicalEnclosingContainer, library.classes.named('Root'));
      expect(m.href, contains('Root/m.html'));
    });

    test(
      'test_inheritedFromSuperclassConstraintOfSuperclassConstraint',
      () async {
        var library = await testBase.bootPackageWithLibrary('''
class Base {
  void m() {}
}

mixin M1 on Base {}

mixin M2 on M1 {}
''');
        var m = library.mixins.named('M2').instanceMethods.named('m');
        expect(m.canonicalEnclosingContainer, library.classes.named('Base'));
        expect(m.href, contains('Base/m.html'));
      },
    );

    test('test_inheritedFromSuperclassConstraint_byClassUsingMixin', () async {
      var library = await testBase.bootPackageWithLibrary('''
class Base {
  void m() {}
}

mixin M on Base {}

class C extends Base with M {}
''');
      var m = library.classes.named('C').instanceMethods.named('m');
      expect(m.canonicalEnclosingContainer, library.classes.named('Base'));
      expect(m.href, contains('Base/m.html'));
    });

    test(
      'test_inheritedFromSuperclassConstraint_byClassImplementingMixin',
      () async {
        var library = await testBase.bootPackageWithLibrary('''
class Base {
  void m() {}
}

mixin M on Base {}

abstract class C implements M {}
''');
        // `C` reaches `Base` only through the superclass constraint of `M`.
        var m = library.classes.named('C').instanceMethods.named('m');
        expect(m.canonicalEnclosingContainer, library.classes.named('Base'));
        expect(m.href, contains('Base/m.html'));
      },
    );

    test('test_inheritedFromTwoSuperclassConstraints', () async {
      var library = await testBase.bootPackageWithLibrary('''
class A {
  void a() {}
}

class B {
  void b() {}
}

mixin M on A, B {}
''');
      var m = library.mixins.named('M');
      expect(
        m.instanceMethods.named('a').canonicalEnclosingContainer,
        library.classes.named('A'),
      );
      expect(
        m.instanceMethods.named('b').canonicalEnclosingContainer,
        library.classes.named('B'),
      );
    });

    test('test_inheritedFromObject', () async {
      var library = await testBase.bootPackageWithLibrary('''
mixin M {}
''');
      // `Object` is the superclass constraint of a mixin that declares none.
      var toString = library.mixins
          .named('M')
          .instanceMethods
          .named('toString');
      expect(toString.canonicalEnclosingContainer!.isDartCoreObject, isTrue);
    });

    test('test_inheritedFromPrivateSuperclassConstraint', () async {
      var library = await testBase.bootPackageWithLibrary('''
abstract class _Base {
  void m() {}
}

mixin M on _Base {}
''');
      var mixin = library.mixins.named('M');
      var m = mixin.instanceMethods.named('m');
      // `_Base` has no page, so `m` is documented on the mixin.
      expect(m.canonicalEnclosingContainer, mixin);
      expect(m.isCanonical, isTrue);
      expect(m.href, contains('M/m.html'));
    });
  });
}

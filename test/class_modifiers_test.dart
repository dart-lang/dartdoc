// Copyright (c) 2023, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

import 'package:dartdoc/src/model/tag.dart';
import 'package:test/test.dart';

import 'dartdoc_test_base.dart';
import 'src/utils.dart';

void main() {
  if (classModifiersAllowed) {
    group('ClassModifiersTest', () {
      late DartdocTestBase testBase;

      setUp(() async {
        testBase = DartdocTestBase(libraryName: 'class_modifiers');
        await testBase.setUp();
      });

      // From the table in the class modifiers feature specification.
      test('test_tableOfModifiers', () async {
        var library = await testBase.bootPackageWithLibrary('''
class A {}
base class B {}
interface class C {}
final class D {}
sealed class E {}
abstract class F {}
abstract base class G {}
abstract interface class H {}
abstract final class I {}
mixin class J {}
base mixin class K {}
abstract mixin class L {}
abstract base mixin class M {}
mixin N {}
base mixin O {}
''');
        // This almost seems worth a map and loop, but leaving expanded for now for
        // test clarity.
        var aClass = library.classes.named('A');
        var bClass = library.classes.named('B');
        var cClass = library.classes.named('C');
        var dClass = library.classes.named('D');
        var eClass = library.classes.named('E');
        var fClass = library.classes.named('F');
        var gClass = library.classes.named('G');
        var hClass = library.classes.named('H');
        var iClass = library.classes.named('I');
        var jClass = library.classes.named('J');
        var kClass = library.classes.named('K');
        var lClass = library.classes.named('L');
        var mClass = library.classes.named('M');
        var nMixin = library.mixins.named('N');
        var oMixin = library.mixins.named('O');
        expect(aClass.tags, <Tag>[]);
        expect(bClass.tags.map((m) => m.name), ['base']);
        expect(cClass.tags.map((m) => m.name), ['interface']);
        expect(dClass.tags.map((m) => m.name), ['final']);
        expect(eClass.tags.map((m) => m.name), ['sealed']);
        expect(fClass.tags.map((m) => m.name), ['abstract']);
        expect(gClass.tags.map((m) => m.name), ['abstract', 'base']);
        expect(hClass.tags.map((m) => m.name), ['abstract', 'interface']);
        expect(iClass.tags.map((m) => m.name), ['abstract', 'final']);
        expect(jClass.tags.map((m) => m.name), ['mixin']);
        expect(kClass.tags.map((m) => m.name), ['base', 'mixin']);
        expect(lClass.tags.map((m) => m.name), ['abstract', 'mixin']);
        expect(mClass.tags.map((m) => m.name), ['abstract', 'base', 'mixin']);
        expect(nMixin.tags.map((m) => m.name), <Tag>[]);
        expect(oMixin.tags.map((m) => m.name), ['base']);
      });

      test('test_abstractSealed', () async {
        var library = await testBase.bootPackageWithLibrary('''
abstract class A {}
sealed class B extends A {}
''');
        var bClass = library.classes.named('B');
        expect(bClass.tags.map((m) => m.name), [
          'sealed',
        ]); // *not* sealed abstract
      });

      test('test_inferredModifiers', () async {
        var library = await testBase.bootPackageWithLibrary('''
base class A {}
sealed class B extends A {}
base class C extends B {}

interface class D {}
sealed class E extends D {}
interface class F extends E {}

final class G {}
sealed class H extends G {}
final class I extends H {}

class J {}
base mixin K on J {}
sealed class L extends J with K {}
base class M extends L {}
''');
        var bClass = library.classes.named('B');
        var cClass = library.classes.named('C');
        var eClass = library.classes.named('E');
        var fClass = library.classes.named('F');
        var hClass = library.classes.named('H');
        var iClass = library.classes.named('I');
        var lClass = library.classes.named('L');
        var mClass = library.classes.named('M');
        expect(bClass.tags.map((m) => m.name), ['sealed']); // *not* sealed base
        expect(cClass.tags.map((m) => m.name), ['base']);
        expect(eClass.tags.map((m) => m.name), ['sealed']);
        expect(fClass.tags.map((m) => m.name), ['interface']);
        expect(hClass.tags.map((m) => m.name), ['sealed']);
        expect(iClass.tags.map((m) => m.name), ['final']);
        expect(lClass.tags.map((m) => m.name), ['sealed']);
        expect(mClass.tags.map((m) => m.name), ['base']);
      });
    });
  }
}

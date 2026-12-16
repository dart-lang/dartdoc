// Copyright (c) 2026, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion While not strictly disallowed by the language, any other
/// placement of a comment with the `///` syntax, is not considered a doc
/// comment, and hence should be ignored by documentation tools.
/// @author sgrekhov22@gmail.com
library;

import 'package:test/test.dart';

import '../src/utils.dart';
import 'co19_test_base.dart';

void main() {
  group('PlacementParametersConstructorsTest', () {
    late Co19TestBase testBase;

    setUp(() async {
      testBase = Co19TestBase();
      await testBase.setUp();
    });

    // Check that doc comments placed inside a parameter list of a constructor
    // are not associated with the constructor.
    test('test_constructorParameters1', () async {
      var library = await testBase.bootPackageWithLibrary('''
class C {
  int z;

  C(/// Line 1
    int x, [
    /// Line 2
    this.z = 0]);

  C.named({
    /// Line 3
    int x = 0,
    /// Line 4
    required this.z});

  factory C.factory(/// Line 5
    int x) => C(x);
}
''');
      var c = library.classes.named('C');
      var c1 = c.constructors.named('C.new');
      expect(c1.documentation, isEmpty);
      var c2 = c.constructors.named('C.named');
      expect(c2.documentation, isEmpty);
      var c3 = c.constructors.named('C.factory');
      expect(c3.documentation, isEmpty);
    });

    // Check that doc comments placed inside a parameter list of a constructor
    // are ignored.
    failingTest(
      'test_constructorParameters2',
      reason:
          'Parameter.documentation does not ignore doc comments on '
          'non-declaring parameters (spec v1.2, §6.2.3)',
      () async {
        var library = await testBase.bootPackageWithLibrary('''
class C {
  int z;

  C(/// Line 1
    int x, [
    /// Line 2
    this.z = 0]);

  C.named({
    /// Line 3
    int x = 0,
    /// Line 4
    required this.z});

  factory C.factory(/// Line 5
    int x) => C(x);
}
''');
        var c = library.classes.named('C');
        var c1 = c.constructors.named('C.new');
        expect(c1.parameters.named('x').documentation, isEmpty);
        expect(c1.parameters.named('z').documentation, isEmpty);
        var c2 = c.constructors.named('C.named');
        expect(c2.parameters.named('x').documentation, isEmpty);
        expect(c2.parameters.named('z').documentation, isEmpty);
        var c3 = c.constructors.named('C.factory');
        expect(c3.parameters.named('x').documentation, isEmpty);
      },
    );

    // Check that block-based doc comments placed inside a parameter list of a
    // constructor are not associated with the constructor.
    test('test_blockConstructorParameters1', () async {
      var library = await testBase.bootPackageWithLibrary('''
class C {
  int z;

  C(/** Line 1 */ int x, [
    /** Line 2
     */
    this.z = 0]);

  C.named({
    /** Line 3 */
    int x = 0,
    /** Line 4
     */
    required this.z});

  factory C.factory(/** Line 5 */ int x) => C(x);
}
''');
      var c = library.classes.named('C');
      var c1 = c.constructors.named('C.new');
      expect(c1.documentation, isEmpty);
      var c2 = c.constructors.named('C.named');
      expect(c2.documentation, isEmpty);
      var c3 = c.constructors.named('C.factory');
      expect(c3.documentation, isEmpty);
    });

    // Check that block-based doc comments placed inside a parameter list of a
    // constructor are ignored.
    failingTest(
      'test_blockConstructorParameters2',
      reason:
          'Parameter.documentation does not ignore doc comments on '
          'non-declaring parameters (spec v1.2, §6.2.3)',
      () async {
        var library = await testBase.bootPackageWithLibrary('''
class C {
  int z;

  C(/** Line 1 */ int x, [
    /** Line 2
     */
    this.z = 0]);

  C.named({
    /** Line 3 */
    int x = 0,
    /** Line 4
     */
    required this.z});

  factory C.factory(/** Line 5 */ int x) => C(x);
}
''');
        var c = library.classes.named('C');
        var c1 = c.constructors.named('C.new');
        expect(c1.parameters.named('x').documentation, isEmpty);
        expect(c1.parameters.named('z').documentation, isEmpty);
        var c2 = c.constructors.named('C.named');
        expect(c2.parameters.named('x').documentation, isEmpty);
        expect(c2.parameters.named('z').documentation, isEmpty);
        var c3 = c.constructors.named('C.factory');
        expect(c3.parameters.named('x').documentation, isEmpty);
      },
    );

    // Check that doc comments placed inside a parameter list of an enum
    // constructor are not associated with the constructor.
    test('test_enumConstructorParameters1', () async {
      var library = await testBase.bootPackageWithLibrary('''
enum E {
  e0(0);
  final int z;

  const E(/// Line 1
    int x, [
    /// Line 2
    this.z = 0]);

  const E.named({
    /// Line 3
    int x = 0,
    /// Line 4
    required this.z});

  factory E.factory(/// Line 5
    int x) => E.e0;
}
''');
      var e = library.enums.named('E');
      var c1 = e.constructors.named('E.new');
      expect(c1.documentation, isEmpty);
      var c2 = e.constructors.named('E.named');
      expect(c2.documentation, isEmpty);
      var c3 = e.constructors.named('E.factory');
      expect(c3.documentation, isEmpty);
    });

    // Check that doc comments placed inside a parameter list of an enum
    // constructor are ignored.
    failingTest(
      'test_enumConstructorParameters2',
      reason:
          'Parameter.documentation does not ignore doc comments on '
          'non-declaring parameters (spec v1.2, §6.2.3)',
      () async {
        var library = await testBase.bootPackageWithLibrary('''
enum E {
  e0(0);
  final int z;

  const E(/// Line 1
    int x, [
    /// Line 2
    this.z = 0]);

  const E.named({
    /// Line 3
    int x = 0,
    /// Line 4
    required this.z});

  factory E.factory(/// Line 5
    int x) => E.e0;
}
''');
        var e = library.enums.named('E');
        var c1 = e.constructors.named('E.new');
        expect(c1.parameters.named('x').documentation, isEmpty);
        expect(c1.parameters.named('z').documentation, isEmpty);
        var c2 = e.constructors.named('E.named');
        expect(c2.parameters.named('x').documentation, isEmpty);
        expect(c2.parameters.named('z').documentation, isEmpty);
        var c3 = e.constructors.named('E.factory');
        expect(c3.parameters.named('x').documentation, isEmpty);
      },
    );

    // Check that block-based doc comments placed inside a parameter list of an
    // enum constructor are not associated with the constructor.
    test('test_blockEnumConstructorParameters1', () async {
      var library = await testBase.bootPackageWithLibrary('''
enum E {
  e0(0);
  final int z;

  const E(/** Line 1 */ int x, [
    /** Line 2
     */
    this.z = 0]);

  const E.named({
    /** Line 3 */
    int x = 0,
    /** Line 4
     */
    required this.z});

  factory E.factory(/** Line 5 */ int x) => E.e0;
}
''');
      var e = library.enums.named('E');
      var c1 = e.constructors.named('E.new');
      expect(c1.documentation, isEmpty);
      var c2 = e.constructors.named('E.named');
      expect(c2.documentation, isEmpty);
      var c3 = e.constructors.named('E.factory');
      expect(c3.documentation, isEmpty);
    });

    // Check that block-based doc comments placed inside a parameter list of an
    // enum constructor are ignored.
    failingTest(
      'test_blockEnumConstructorParameters2',
      reason:
          'Parameter.documentation does not ignore doc comments on '
          'non-declaring parameters (spec v1.2, §6.2.3)',
      () async {
        var library = await testBase.bootPackageWithLibrary('''
enum E {
  e0(0);
  final int z;

  const E(/** Line 1 */ int x, [
    /** Line 2
     */
    this.z = 0]);

  const E.named({
    /** Line 3 */
    int x = 0,
    /** Line 4
     */
    required this.z});

  factory E.factory(/** Line 5 */ int x) => E.e0;
}
''');
        var e = library.enums.named('E');
        var c1 = e.constructors.named('E.new');
        expect(c1.parameters.named('x').documentation, isEmpty);
        expect(c1.parameters.named('z').documentation, isEmpty);
        var c2 = e.constructors.named('E.named');
        expect(c2.parameters.named('x').documentation, isEmpty);
        expect(c2.parameters.named('z').documentation, isEmpty);
        var c3 = e.constructors.named('E.factory');
        expect(c3.parameters.named('x').documentation, isEmpty);
      },
    );

    // Check that doc comments placed inside a parameter list of an extension
    // type constructor are not associated with the constructor.
    test('test_extensionTypeConstructorParameters1', () async {
      var library = await testBase.bootPackageWithLibrary('''
extension type ET._(int z) {
  ET(/// Line 1
    int x, [
    /// Line 2
    this.z = 0]);

  ET.named({
    /// Line 3
    int x = 0,
    /// Line 4
    required this.z});

  factory ET.factory(/// Line 5
    int x) => ET(x);
}
''');
      var et = library.extensionTypes.named('ET');
      var c1 = et.constructors.named('ET.new');
      expect(c1.documentation, isEmpty);
      var c2 = et.constructors.named('ET.named');
      expect(c2.documentation, isEmpty);
      var c3 = et.constructors.named('ET.factory');
      expect(c3.documentation, isEmpty);
    });

    // Check that doc comments placed inside a parameter list of an extension
    // type constructor are ignored.
    failingTest(
      'test_extensionTypeConstructorParameters2',
      reason:
          'Parameter.documentation does not ignore doc comments on '
          'non-declaring parameters (spec v1.2, §6.2.3)',
      () async {
        var library = await testBase.bootPackageWithLibrary('''
extension type ET._(int z) {
  ET(/// Line 1
    int x, [
    /// Line 2
    this.z = 0]);

  ET.named({
    /// Line 3
    int x = 0,
    /// Line 4
    required this.z});

  factory ET.factory(/// Line 5
    int x) => ET(x);
}
''');
        var et = library.extensionTypes.named('ET');
        var c1 = et.constructors.named('ET.new');
        expect(c1.parameters.named('x').documentation, isEmpty);
        expect(c1.parameters.named('z').documentation, isEmpty);
        var c2 = et.constructors.named('ET.named');
        expect(c2.parameters.named('x').documentation, isEmpty);
        expect(c2.parameters.named('z').documentation, isEmpty);
        var c3 = et.constructors.named('ET.factory');
        expect(c3.parameters.named('x').documentation, isEmpty);
      },
    );

    // Check that block-based doc comments placed inside a parameter list of an
    // extension type constructor are not associated with the constructor.
    test('test_blockExtensionTypeConstructorParameters1', () async {
      var library = await testBase.bootPackageWithLibrary('''
extension type ET._(int z) {
  ET(/** Line 1 */ int x, [
    /** Line 2
     */
    this.z = 0]);

  ET.named({
    /** Line 3 */
    int x = 0,
    /** Line 4
     */
    required this.z});

  factory ET.factory(/** Line 5 */ int x) => ET(x);
}
''');
      var et = library.extensionTypes.named('ET');
      var c1 = et.constructors.named('ET.new');
      expect(c1.documentation, isEmpty);
      var c2 = et.constructors.named('ET.named');
      expect(c2.documentation, isEmpty);
      var c3 = et.constructors.named('ET.factory');
      expect(c3.documentation, isEmpty);
    });

    // Check that block-based doc comments placed inside a parameter list of an
    // extension type constructor are ignored.
    failingTest(
      'test_blockExtensionTypeConstructorParameters2',
      reason:
          'Parameter.documentation does not ignore doc comments on '
          'non-declaring parameters (spec v1.2, §6.2.3)',
      () async {
        var library = await testBase.bootPackageWithLibrary('''
extension type ET._(int z) {
  ET(/** Line 1 */ int x, [
    /** Line 2
     */
    this.z = 0]);

  ET.named({
    /** Line 3 */
    int x = 0,
    /** Line 4
     */
    required this.z});

  factory ET.factory(/** Line 5 */ int x) => ET(x);
}
''');
        var et = library.extensionTypes.named('ET');
        var c1 = et.constructors.named('ET.new');
        expect(c1.parameters.named('x').documentation, isEmpty);
        expect(c1.parameters.named('z').documentation, isEmpty);
        var c2 = et.constructors.named('ET.named');
        expect(c2.parameters.named('x').documentation, isEmpty);
        expect(c2.parameters.named('z').documentation, isEmpty);
        var c3 = et.constructors.named('ET.factory');
        expect(c3.parameters.named('x').documentation, isEmpty);
      },
    );

    // Check that doc comments placed inside a parameter list of a primary
    // constructor of a class are not associated with the class or with the
    // constructor. Check that a doc comment placed before a declaring parameter
    // documents the field induced by that parameter.
    test('test_primaryConstructorParameters1', () async {
      var library = await testBase.bootPackageWithLibrary('''
class C1(/// Line 1
  int x, [
  /// Line 2
  int z = 0]);

class C2.named({
  /// Line 3
  int x = 0,
  /// Line 4
  required int z});

class C3(
  /// Line 5
  var int x,
  /// Line 6
  final int y,
  /// Line 7
  int z);

class C4.named(
  /// Line 8
  final int x, [
  /// Line 9
  var int y = 0]);

class C5({
  /// Line 10
  required var int x,
  /// Line 11
  final int y = 0});
''');
      var c1 = library.classes.named('C1');
      expect(c1.documentation, isEmpty);
      expect(c1.constructors.named('C1.new').documentation, isEmpty);
      var c2 = library.classes.named('C2');
      expect(c2.documentation, isEmpty);
      expect(c2.constructors.named('C2.named').documentation, isEmpty);
      var c3 = library.classes.named('C3');
      expect(c3.documentation, isEmpty);
      expect(c3.constructors.named('C3.new').documentation, isEmpty);
      expect(c3.instanceFields.named('x').documentation, 'Line 5');
      expect(c3.instanceFields.named('y').documentation, 'Line 6');
      var c4 = library.classes.named('C4');
      expect(c4.documentation, isEmpty);
      expect(c4.constructors.named('C4.named').documentation, isEmpty);
      expect(c4.instanceFields.named('x').documentation, 'Line 8');
      expect(c4.instanceFields.named('y').documentation, 'Line 9');
      var c5 = library.classes.named('C5');
      expect(c5.documentation, isEmpty);
      expect(c5.constructors.named('C5.new').documentation, isEmpty);
      expect(c5.instanceFields.named('x').documentation, 'Line 10');
      expect(c5.instanceFields.named('y').documentation, 'Line 11');
    });

    // Check that doc comments placed inside a non-declaring parameter list of a
    // primary constructor of a class are ignored.
    failingTest(
      'test_primaryConstructorParameters2',
      reason:
          'Parameter.documentation does not ignore doc comments on '
          'non-declaring parameters (spec v1.2, §6.2.3)',
      () async {
        var library = await testBase.bootPackageWithLibrary('''
class C1(/// Line 1
  int x, [
  /// Line 2
  int z = 0]);

class C2.named({
  /// Line 3
  int x = 0,
  /// Line 4
  required int z});
''');
        var c1 = library.classes.named('C1');
        var c1c = c1.constructors.named('C1.new');
        expect(c1c.parameters.named('x').documentation, isEmpty);
        expect(c1c.parameters.named('z').documentation, isEmpty);
        var c2 = library.classes.named('C2');
        var c2c = c2.constructors.named('C2.named');
        expect(c2c.parameters.named('x').documentation, isEmpty);
        expect(c2c.parameters.named('z').documentation, isEmpty);
      },
    );

    // Check that block-based doc comments placed inside a parameter list of a
    // primary constructor of a class are not associated with the class or with
    // the constructor. Check that a block-based doc comment placed before a
    // declaring parameter documents the field induced by that parameter.
    test('test_blockPrimaryConstructorParameters1', () async {
      var library = await testBase.bootPackageWithLibrary('''
class C1(/** Line 1 */ int x, [
  /** Line 2
   */
  int z = 0]);

class C2.named({
  /** Line 3 */
  int x = 0,
  /** Line 4
   */
  required int z});

class C3(/** Line 5 */ var int x,
  /** Line 6
   */
  final int y,
  /** Line 7 */ int z);

class C4.named(/** Line 8 */ final int x, [
  /** Line 9
   */
  var int y = 0]);

class C5({/** Line 10 */ required var int x,
  /** Line 11
   */
  final int y = 0});
''');
      var c1 = library.classes.named('C1');
      expect(c1.documentation, isEmpty);
      expect(c1.constructors.named('C1.new').documentation, isEmpty);
      var c2 = library.classes.named('C2');
      expect(c2.documentation, isEmpty);
      expect(c2.constructors.named('C2.named').documentation, isEmpty);
      var c3 = library.classes.named('C3');
      expect(c3.documentation, isEmpty);
      expect(c3.constructors.named('C3.new').documentation, isEmpty);
      expect(c3.instanceFields.named('x').documentation, 'Line 5');
      expect(c3.instanceFields.named('y').documentation, 'Line 6');
      var c4 = library.classes.named('C4');
      expect(c4.documentation, isEmpty);
      expect(c4.constructors.named('C4.named').documentation, isEmpty);
      expect(c4.instanceFields.named('x').documentation, 'Line 8');
      expect(c4.instanceFields.named('y').documentation, 'Line 9');
      var c5 = library.classes.named('C5');
      expect(c5.documentation, isEmpty);
      expect(c5.constructors.named('C5.new').documentation, isEmpty);
      expect(c5.instanceFields.named('x').documentation, 'Line 10');
      expect(c5.instanceFields.named('y').documentation, 'Line 11');
    });

    // Check that block-based doc comments placed inside a non-declaring
    // parameter list of a primary constructor of a class are ignored.
    failingTest(
      'test_blockPrimaryConstructorParameters2',
      reason:
          'Parameter.documentation does not ignore doc comments on '
          'non-declaring parameters (spec v1.2, §6.2.3)',
      () async {
        var library = await testBase.bootPackageWithLibrary('''
class C1(/** Line 1 */ int x, [
  /** Line 2
   */
  int z = 0]);

class C2.named({
  /** Line 3 */
  int x = 0,
  /** Line 4
   */
  required int z});
''');
        var c1 = library.classes.named('C1');
        var c1c = c1.constructors.named('C1.new');
        expect(c1c.parameters.named('x').documentation, isEmpty);
        expect(c1c.parameters.named('z').documentation, isEmpty);
        var c2 = library.classes.named('C2');
        var c2c = c2.constructors.named('C2.named');
        expect(c2c.parameters.named('x').documentation, isEmpty);
        expect(c2c.parameters.named('z').documentation, isEmpty);
      },
    );

    // Check that doc comments placed inside a parameter list of a primary
    // constructor of an enum are not associated with the enum or with the
    // constructor. Check that a doc comment placed before a declaring parameter
    // documents the field induced by that parameter.
    test('test_enumPrimaryConstructorParameters1', () async {
      var library = await testBase.bootPackageWithLibrary('''
enum E1(/// Line 1
  int x, [
  /// Line 2
  int z = 0]) {
  e0(1);
}

enum E2.named({
  /// Line 3
  int x = 0,
  /// Line 4
  required int z}) {
  e0.named(z: 1);
}

enum E3(
  /// Line 5
  final int x,
  /// Line 6
  int z, [
  /// Line 7
  final int y = 0]) {
  e0(1, 2);
}

enum E4.named({
  /// Line 8
  required final int x,
  /// Line 9
  final int y = 0}) {
  e0.named(x: 1);
}
''');
      var e1 = library.enums.named('E1');
      expect(e1.documentation, isEmpty);
      expect(e1.constructors.named('E1.new').documentation, isEmpty);
      var e2 = library.enums.named('E2');
      expect(e2.documentation, isEmpty);
      expect(e2.constructors.named('E2.named').documentation, isEmpty);
      var e3 = library.enums.named('E3');
      expect(e3.documentation, isEmpty);
      expect(e3.constructors.named('E3.new').documentation, isEmpty);
      expect(e3.instanceFields.named('x').documentation, 'Line 5');
      expect(e3.instanceFields.named('y').documentation, 'Line 7');
      var e4 = library.enums.named('E4');
      expect(e4.documentation, isEmpty);
      expect(e4.constructors.named('E4.named').documentation, isEmpty);
      expect(e4.instanceFields.named('x').documentation, 'Line 8');
      expect(e4.instanceFields.named('y').documentation, 'Line 9');
    });

    // Check that doc comments placed inside a non-declaring parameter list of a
    // primary constructor of an enum are ignored.
    failingTest(
      'test_enumPrimaryConstructorParameters2',
      reason:
          'Parameter.documentation does not ignore doc comments on '
          'non-declaring parameters (spec v1.2, §6.2.3)',
      () async {
        var library = await testBase.bootPackageWithLibrary('''
enum E1(/// Line 1
  int x, [
  /// Line 2
  int z = 0]) {
  e0(1);
}

enum E2.named({
  /// Line 3
  int x = 0,
  /// Line 4
  required int z}) {
  e0.named(z: 1);
}
''');
        var e1 = library.enums.named('E1');
        var e1c = e1.constructors.named('E1.new');
        expect(e1c.parameters.named('x').documentation, isEmpty);
        expect(e1c.parameters.named('z').documentation, isEmpty);
        var e2 = library.enums.named('E2');
        var e2c = e2.constructors.named('E2.named');
        expect(e2c.parameters.named('x').documentation, isEmpty);
        expect(e2c.parameters.named('z').documentation, isEmpty);
      },
    );

    // Check that block-based doc comments placed inside a parameter list of a
    // primary constructor of an enum are not associated with the enum or with
    // the constructor. Check that a block-based doc comment placed before a
    // declaring parameter documents the field induced by that parameter.
    test('test_blockEnumPrimaryConstructorParameters1', () async {
      var library = await testBase.bootPackageWithLibrary('''
enum E1(/** Line 1 */ int x, [
  /** Line 2
   */
  int z = 0]) {
  e0(1);
}

enum E2.named({
  /** Line 3 */
  int x = 0,
  /** Line 4
   */
  required int z}) {
  e0.named(z: 1);
}

enum E3(/** Line 5 */ final int x,
  /** Line 6 */ int z, [
  /** Line 7
   */
  final int y = 0]) {
  e0(1, 2);
}

enum E4.named({/** Line 8 */ required final int x,
  /** Line 9
   */
  final int y = 0}) {
  e0.named(x: 1);
}
''');
      var e1 = library.enums.named('E1');
      expect(e1.documentation, isEmpty);
      expect(e1.constructors.named('E1.new').documentation, isEmpty);
      var e2 = library.enums.named('E2');
      expect(e2.documentation, isEmpty);
      expect(e2.constructors.named('E2.named').documentation, isEmpty);
      var e3 = library.enums.named('E3');
      expect(e3.documentation, isEmpty);
      expect(e3.constructors.named('E3.new').documentation, isEmpty);
      expect(e3.instanceFields.named('x').documentation, 'Line 5');
      expect(e3.instanceFields.named('y').documentation, 'Line 7');
      var e4 = library.enums.named('E4');
      expect(e4.documentation, isEmpty);
      expect(e4.constructors.named('E4.named').documentation, isEmpty);
      expect(e4.instanceFields.named('x').documentation, 'Line 8');
      expect(e4.instanceFields.named('y').documentation, 'Line 9');
    });

    // Check that block-based doc comments placed inside a non-declaring
    // parameter list of a primary constructor of an enum are ignored.
    failingTest(
      'test_blockEnumPrimaryConstructorParameters2',
      reason:
          'Parameter.documentation does not ignore doc comments on '
          'non-declaring parameters (spec v1.2, §6.2.3)',
      () async {
        var library = await testBase.bootPackageWithLibrary('''
enum E1(/** Line 1 */ int x, [
  /** Line 2
   */
  int z = 0]) {
  e0(1);
}

enum E2.named({
  /** Line 3 */
  int x = 0,
  /** Line 4
   */
  required int z}) {
  e0.named(z: 1);
}
''');
        var e1 = library.enums.named('E1');
        var e1c = e1.constructors.named('E1.new');
        expect(e1c.parameters.named('x').documentation, isEmpty);
        expect(e1c.parameters.named('z').documentation, isEmpty);
        var e2 = library.enums.named('E2');
        var e2c = e2.constructors.named('E2.named');
        expect(e2c.parameters.named('x').documentation, isEmpty);
        expect(e2c.parameters.named('z').documentation, isEmpty);
      },
    );

    // Check that doc comments placed inside a parameter list of a primary
    // constructor of an extension type are not associated with the extension
    // type or with the constructor. The parameter of a primary constructor of
    // an extension type is always a declaring parameter, so check that the doc
    // comment documents the representation field.
    test('test_extensionTypePrimaryConstructorParameters1', () async {
      var library = await testBase.bootPackageWithLibrary('''
extension type ET1(/// Line 1
  int x) {}

extension type ET2.named(/// Line 2
  int x) {}

extension type ET3(
  /// Line 3
  final int x) {}
''');
      var et1 = library.extensionTypes.named('ET1');
      expect(et1.documentation, isEmpty);
      expect(et1.constructors.named('ET1.new').documentation, isEmpty);
      expect(et1.instanceFields.named('x').documentation, 'Line 1');
      var et2 = library.extensionTypes.named('ET2');
      expect(et2.documentation, isEmpty);
      expect(et2.constructors.named('ET2.named').documentation, isEmpty);
      expect(et2.instanceFields.named('x').documentation, 'Line 2');
      var et3 = library.extensionTypes.named('ET3');
      expect(et3.documentation, isEmpty);
      expect(et3.constructors.named('ET3.new').documentation, isEmpty);
      expect(et3.instanceFields.named('x').documentation, 'Line 3');
    });

    // Check that block-based doc comments placed inside a parameter list of a
    // primary constructor of an extension type are not associated with the
    // extension type or with the constructor. The parameter of a primary
    // constructor of an extension type is always a declaring parameter, so
    // check that the doc comment documents the representation field.
    test('test_blockExtensionTypePrimaryConstructorParameters1', () async {
      var library = await testBase.bootPackageWithLibrary('''
extension type ET1(/** Line 1 */ int x) {}

extension type ET2.named(/** Line 2
  */
  int x) {}

extension type ET3(/** Line 3 */ final int x) {}
''');
      var et1 = library.extensionTypes.named('ET1');
      expect(et1.documentation, isEmpty);
      expect(et1.constructors.named('ET1.new').documentation, isEmpty);
      expect(et1.instanceFields.named('x').documentation, 'Line 1');
      var et2 = library.extensionTypes.named('ET2');
      expect(et2.documentation, isEmpty);
      expect(et2.constructors.named('ET2.named').documentation, isEmpty);
      expect(et2.instanceFields.named('x').documentation, 'Line 2');
      var et3 = library.extensionTypes.named('ET3');
      expect(et3.documentation, isEmpty);
      expect(et3.constructors.named('ET3.new').documentation, isEmpty);
      expect(et3.instanceFields.named('x').documentation, 'Line 3');
    });

    // Check that doc comments placed between `(` and `[` or `{` of a parameter
    // list of a constructor are not associated with the constructor and its
    // parameters.
    test('test_constructorOptionalParameters', () async {
      var library = await testBase.bootPackageWithLibrary('''
class C {
  int z;

  C(/// Line 1
    [this.z = 0]);

  C.named(/// Line 2
    {int x = 0, this.z = 0});

  factory C.factory1(/// Line 3
    [int x = 0]) => C(x);

  factory C.factory2(/// Line 4
    {required int x}) => C(x);
}
''');
      var c = library.classes.named('C');
      var c1 = c.constructors.named('C.new');
      expect(c1.documentation, isEmpty);
      expect(c1.parameters.named('z').documentation, isEmpty);
      var c2 = c.constructors.named('C.named');
      expect(c2.documentation, isEmpty);
      expect(c2.parameters.named('x').documentation, isEmpty);
      expect(c2.parameters.named('z').documentation, isEmpty);
      var c3 = c.constructors.named('C.factory1');
      expect(c3.documentation, isEmpty);
      expect(c3.parameters.named('x').documentation, isEmpty);
      var c4 = c.constructors.named('C.factory2');
      expect(c4.documentation, isEmpty);
      expect(c4.parameters.named('x').documentation, isEmpty);
    });

    // Check that block-based doc comments placed between `(` and `[` or `{` of
    // a parameter list of a constructor are not associated with the constructor
    // and its parameters.
    test('test_blockConstructorOptionalParameters', () async {
      var library = await testBase.bootPackageWithLibrary('''
class C {
  int z;

  C(/** Line 1 */ [this.z = 0]);

  C.named(/** Line 2
   */
  {int x = 0, this.z = 0});

  factory C.factory1(/** Line 3 */ [int x = 0]) => C(x);

  factory C.factory2(/** Line 4
   */
  {required int x}) => C(x);
}
''');
      var c = library.classes.named('C');
      var c1 = c.constructors.named('C.new');
      expect(c1.documentation, isEmpty);
      expect(c1.parameters.named('z').documentation, isEmpty);
      var c2 = c.constructors.named('C.named');
      expect(c2.documentation, isEmpty);
      expect(c2.parameters.named('x').documentation, isEmpty);
      expect(c2.parameters.named('z').documentation, isEmpty);
      var c3 = c.constructors.named('C.factory1');
      expect(c3.documentation, isEmpty);
      expect(c3.parameters.named('x').documentation, isEmpty);
      var c4 = c.constructors.named('C.factory2');
      expect(c4.documentation, isEmpty);
      expect(c4.parameters.named('x').documentation, isEmpty);
    });

    // Check that doc comments placed between `(` and `[` or `{` of a parameter
    // list of an enum constructor are not associated with the constructor and
    // its parameters.
    test('test_enumConstructorOptionalParameters', () async {
      var library = await testBase.bootPackageWithLibrary('''
enum E {
  e0;
  final int z;

  const E(/// Line 1
    [this.z = 0]);

  const E.named(/// Line 2
    {int x = 0, this.z = 0});

  factory E.factory1(/// Line 3
    [int x = 0]) => E.e0;

  factory E.factory2(/// Line 4
    {required int x}) => E.e0;
}
''');
      var e = library.enums.named('E');
      var c1 = e.constructors.named('E.new');
      expect(c1.documentation, isEmpty);
      expect(c1.parameters.named('z').documentation, isEmpty);
      var c2 = e.constructors.named('E.named');
      expect(c2.documentation, isEmpty);
      expect(c2.parameters.named('x').documentation, isEmpty);
      expect(c2.parameters.named('z').documentation, isEmpty);
      var c3 = e.constructors.named('E.factory1');
      expect(c3.documentation, isEmpty);
      expect(c3.parameters.named('x').documentation, isEmpty);
      var c4 = e.constructors.named('E.factory2');
      expect(c4.documentation, isEmpty);
      expect(c4.parameters.named('x').documentation, isEmpty);
    });

    // Check that block-based doc comments placed between `(` and `[` or `{` of
    // a parameter list of an enum constructor are not associated with the
    // constructor and its parameters.
    test('test_blockEnumConstructorOptionalParameters', () async {
      var library = await testBase.bootPackageWithLibrary('''
enum E {
  e0;
  final int z;

  const E(/** Line 1 */ [this.z = 0]);

  const E.named(/** Line 2
   */
  {int x = 0, this.z = 0});

  factory E.factory1(/** Line 3 */ [int x = 0]) => E.e0;

  factory E.factory2(/** Line 4
   */
  {required int x}) => E.e0;
}
''');
      var e = library.enums.named('E');
      var c1 = e.constructors.named('E.new');
      expect(c1.documentation, isEmpty);
      expect(c1.parameters.named('z').documentation, isEmpty);
      var c2 = e.constructors.named('E.named');
      expect(c2.documentation, isEmpty);
      expect(c2.parameters.named('x').documentation, isEmpty);
      expect(c2.parameters.named('z').documentation, isEmpty);
      var c3 = e.constructors.named('E.factory1');
      expect(c3.documentation, isEmpty);
      expect(c3.parameters.named('x').documentation, isEmpty);
      var c4 = e.constructors.named('E.factory2');
      expect(c4.documentation, isEmpty);
      expect(c4.parameters.named('x').documentation, isEmpty);
    });

    // Check that doc comments placed between `(` and `[` or `{` of a parameter
    // list of an extension type constructor are not associated with the
    // constructor and its parameters.
    test('test_extensionTypeConstructorOptionalParameters', () async {
      var library = await testBase.bootPackageWithLibrary('''
extension type ET._(int z) {
  ET(/// Line 1
    [this.z = 0]);

  ET.named(/// Line 2
    {int x = 0, this.z = 0});

  factory ET.factory1(/// Line 3
    [int x = 0]) => ET(x);

  factory ET.factory2(/// Line 4
    {required int x}) => ET(x);
}
''');
      var et = library.extensionTypes.named('ET');
      var c1 = et.constructors.named('ET.new');
      expect(c1.documentation, isEmpty);
      expect(c1.parameters.named('z').documentation, isEmpty);
      var c2 = et.constructors.named('ET.named');
      expect(c2.documentation, isEmpty);
      expect(c2.parameters.named('x').documentation, isEmpty);
      expect(c2.parameters.named('z').documentation, isEmpty);
      var c3 = et.constructors.named('ET.factory1');
      expect(c3.documentation, isEmpty);
      expect(c3.parameters.named('x').documentation, isEmpty);
      var c4 = et.constructors.named('ET.factory2');
      expect(c4.documentation, isEmpty);
      expect(c4.parameters.named('x').documentation, isEmpty);
    });

    // Check that block-based doc comments placed between `(` and `[` or `{` of
    // a parameter list of an extension type constructor are not associated with
    // the constructor and its parameters.
    test('test_blockExtensionTypeConstructorOptionalParameters', () async {
      var library = await testBase.bootPackageWithLibrary('''
extension type ET._(int z) {
  ET(/** Line 1 */ [this.z = 0]);

  ET.named(/** Line 2
   */
  {int x = 0, this.z = 0});

  factory ET.factory1(/** Line 3 */ [int x = 0]) => ET(x);

  factory ET.factory2(/** Line 4
   */
  {required int x}) => ET(x);
}
''');
      var et = library.extensionTypes.named('ET');
      var c1 = et.constructors.named('ET.new');
      expect(c1.documentation, isEmpty);
      expect(c1.parameters.named('z').documentation, isEmpty);
      var c2 = et.constructors.named('ET.named');
      expect(c2.documentation, isEmpty);
      expect(c2.parameters.named('x').documentation, isEmpty);
      expect(c2.parameters.named('z').documentation, isEmpty);
      var c3 = et.constructors.named('ET.factory1');
      expect(c3.documentation, isEmpty);
      expect(c3.parameters.named('x').documentation, isEmpty);
      var c4 = et.constructors.named('ET.factory2');
      expect(c4.documentation, isEmpty);
      expect(c4.parameters.named('x').documentation, isEmpty);
    });

    // Check that doc comments placed between `(` and `[` or `{` of a parameter
    // list of a primary constructor of a class are not associated with the
    // class, the constructor, its parameters and the fields induced by
    // declaring parameters.
    test('test_primaryConstructorOptionalParameters', () async {
      var library = await testBase.bootPackageWithLibrary('''
class C1(/// Line 1
  [int x = 0]);

class C2.named(/// Line 2
  {int x = 0, int z = 0});

class C3(/// Line 3
  [var int x = 0]);

class C4.named(/// Line 4
  {final int x = 0, var int z = 0});
''');
      var c1 = library.classes.named('C1');
      expect(c1.documentation, isEmpty);
      var c1c = c1.constructors.named('C1.new');
      expect(c1c.documentation, isEmpty);
      expect(c1c.parameters.named('x').documentation, isEmpty);
      var c2 = library.classes.named('C2');
      expect(c2.documentation, isEmpty);
      var c2c = c2.constructors.named('C2.named');
      expect(c2c.documentation, isEmpty);
      expect(c2c.parameters.named('x').documentation, isEmpty);
      expect(c2c.parameters.named('z').documentation, isEmpty);
      var c3 = library.classes.named('C3');
      expect(c3.documentation, isEmpty);
      var c3c = c3.constructors.named('C3.new');
      expect(c3c.documentation, isEmpty);
      expect(c3c.parameters.named('x').documentation, isEmpty);
      expect(c3.instanceFields.named('x').documentation, isEmpty);
      var c4 = library.classes.named('C4');
      expect(c4.documentation, isEmpty);
      var c4c = c4.constructors.named('C4.named');
      expect(c4c.documentation, isEmpty);
      expect(c4c.parameters.named('x').documentation, isEmpty);
      expect(c4c.parameters.named('z').documentation, isEmpty);
      expect(c4.instanceFields.named('x').documentation, isEmpty);
      expect(c4.instanceFields.named('z').documentation, isEmpty);
    });

    // Check that block-based doc comments placed between `(` and `[` or `{` of
    // a parameter list of a primary constructor of a class are not associated
    // with the class, the constructor, its parameters and the fields induced by
    // declaring parameters.
    test('test_blockPrimaryConstructorOptionalParameters', () async {
      var library = await testBase.bootPackageWithLibrary('''
class C1(/** Line 1 */ [int x = 0]);

class C2.named(/** Line 2
  */
  {int x = 0, int z = 0});

class C3(/** Line 3 */ [var int x = 0]);

class C4.named(/** Line 4
  */
  {final int x = 0, var int z = 0});
''');
      var c1 = library.classes.named('C1');
      expect(c1.documentation, isEmpty);
      var c1c = c1.constructors.named('C1.new');
      expect(c1c.documentation, isEmpty);
      expect(c1c.parameters.named('x').documentation, isEmpty);
      var c2 = library.classes.named('C2');
      expect(c2.documentation, isEmpty);
      var c2c = c2.constructors.named('C2.named');
      expect(c2c.documentation, isEmpty);
      expect(c2c.parameters.named('x').documentation, isEmpty);
      expect(c2c.parameters.named('z').documentation, isEmpty);
      var c3 = library.classes.named('C3');
      expect(c3.documentation, isEmpty);
      var c3c = c3.constructors.named('C3.new');
      expect(c3c.documentation, isEmpty);
      expect(c3c.parameters.named('x').documentation, isEmpty);
      expect(c3.instanceFields.named('x').documentation, isEmpty);
      var c4 = library.classes.named('C4');
      expect(c4.documentation, isEmpty);
      var c4c = c4.constructors.named('C4.named');
      expect(c4c.documentation, isEmpty);
      expect(c4c.parameters.named('x').documentation, isEmpty);
      expect(c4c.parameters.named('z').documentation, isEmpty);
      expect(c4.instanceFields.named('x').documentation, isEmpty);
      expect(c4.instanceFields.named('z').documentation, isEmpty);
    });

    // Check that doc comments placed between `(` and `[` or `{` of a parameter
    // list of a primary constructor of an enum are not associated with the
    // enum, the constructor, its parameters and the fields induced by declaring
    // parameters.
    test('test_enumPrimaryConstructorOptionalParameters', () async {
      var library = await testBase.bootPackageWithLibrary('''
enum E1(/// Line 1
  [int x = 0]) {
  e0;
}

enum E2.named(/// Line 2
  {int x = 0}) {
  e0.named();
}

enum E3(/// Line 3
  [final int x = 0]) {
  e0;
}

enum E4.named(/// Line 4
  {final int x = 0}) {
  e0.named();
}
''');
      var e1 = library.enums.named('E1');
      expect(e1.documentation, isEmpty);
      var e1c = e1.constructors.named('E1.new');
      expect(e1c.documentation, isEmpty);
      expect(e1c.parameters.named('x').documentation, isEmpty);
      var e2 = library.enums.named('E2');
      expect(e2.documentation, isEmpty);
      var e2c = e2.constructors.named('E2.named');
      expect(e2c.documentation, isEmpty);
      expect(e2c.parameters.named('x').documentation, isEmpty);
      var e3 = library.enums.named('E3');
      expect(e3.documentation, isEmpty);
      var e3c = e3.constructors.named('E3.new');
      expect(e3c.documentation, isEmpty);
      expect(e3c.parameters.named('x').documentation, isEmpty);
      expect(e3.instanceFields.named('x').documentation, isEmpty);
      var e4 = library.enums.named('E4');
      expect(e4.documentation, isEmpty);
      var e4c = e4.constructors.named('E4.named');
      expect(e4c.documentation, isEmpty);
      expect(e4c.parameters.named('x').documentation, isEmpty);
      expect(e4.instanceFields.named('x').documentation, isEmpty);
    });

    // Check that block-based doc comments placed between `(` and `[` or `{` of
    // a parameter list of a primary constructor of an enum are not associated
    // with the enum, the constructor, its parameters and the fields induced by
    // declaring parameters.
    test('test_blockEnumPrimaryConstructorOptionalParameters', () async {
      var library = await testBase.bootPackageWithLibrary('''
enum E1(/** Line 1 */ [int x = 0]) {
  e0;
}

enum E2.named(/** Line 2
  */
  {int x = 0}) {
  e0.named();
}

enum E3(/** Line 3 */ [final int x = 0]) {
  e0;
}

enum E4.named(/** Line 4
  */
  {final int x = 0}) {
  e0.named();
}
''');
      var e1 = library.enums.named('E1');
      expect(e1.documentation, isEmpty);
      var e1c = e1.constructors.named('E1.new');
      expect(e1c.documentation, isEmpty);
      expect(e1c.parameters.named('x').documentation, isEmpty);
      var e2 = library.enums.named('E2');
      expect(e2.documentation, isEmpty);
      var e2c = e2.constructors.named('E2.named');
      expect(e2c.documentation, isEmpty);
      expect(e2c.parameters.named('x').documentation, isEmpty);
      var e3 = library.enums.named('E3');
      expect(e3.documentation, isEmpty);
      var e3c = e3.constructors.named('E3.new');
      expect(e3c.documentation, isEmpty);
      expect(e3c.parameters.named('x').documentation, isEmpty);
      expect(e3.instanceFields.named('x').documentation, isEmpty);
      var e4 = library.enums.named('E4');
      expect(e4.documentation, isEmpty);
      var e4c = e4.constructors.named('E4.named');
      expect(e4c.documentation, isEmpty);
      expect(e4c.parameters.named('x').documentation, isEmpty);
      expect(e4.instanceFields.named('x').documentation, isEmpty);
    });

    // Check that doc comments placed between `(` and `[` or `{` of a parameter
    // list of a primary constructor of an extension type are not associated
    // with the extension type, the constructor, its parameter and the
    // representation field. The parameter of a primary constructor of an
    // extension type is always a declaring parameter.
    test('test_extensionTypePrimaryConstructorOptionalParameters', () async {
      var library = await testBase.bootPackageWithLibrary('''
extension type ET1(/// Line 1
  [int x = 0]) {}

extension type ET2.named(/// Line 2
  {required int x}) {}

extension type ET3(/// Line 3
  [final int x = 0]) {}

extension type ET4.named(/// Line 4
  {required final int x}) {}
''');
      var et1 = library.extensionTypes.named('ET1');
      expect(et1.documentation, isEmpty);
      var et1c = et1.constructors.named('ET1.new');
      expect(et1c.documentation, isEmpty);
      expect(et1c.parameters.named('x').documentation, isEmpty);
      expect(et1.instanceFields.named('x').documentation, isEmpty);
      var et2 = library.extensionTypes.named('ET2');
      expect(et2.documentation, isEmpty);
      var et2c = et2.constructors.named('ET2.named');
      expect(et2c.documentation, isEmpty);
      expect(et2c.parameters.named('x').documentation, isEmpty);
      expect(et2.instanceFields.named('x').documentation, isEmpty);
      var et3 = library.extensionTypes.named('ET3');
      expect(et3.documentation, isEmpty);
      var et3c = et3.constructors.named('ET3.new');
      expect(et3c.documentation, isEmpty);
      expect(et3c.parameters.named('x').documentation, isEmpty);
      expect(et3.instanceFields.named('x').documentation, isEmpty);
      var et4 = library.extensionTypes.named('ET4');
      expect(et4.documentation, isEmpty);
      var et4c = et4.constructors.named('ET4.named');
      expect(et4c.documentation, isEmpty);
      expect(et4c.parameters.named('x').documentation, isEmpty);
      expect(et4.instanceFields.named('x').documentation, isEmpty);
    });

    // Check that block-based doc comments placed between `(` and `[` or `{` of
    // a parameter list of a primary constructor of an extension type are not
    // associated with the extension type, the constructor, its parameter and
    // the representation field. The parameter of a primary constructor of an
    // extension type is always a declaring parameter.
    test(
      'test_blockExtensionTypePrimaryConstructorOptionalParameters',
      () async {
        var library = await testBase.bootPackageWithLibrary('''
extension type ET1(/** Line 1 */ [int x = 0]) {}

extension type ET2.named(/** Line 2
  */
  {required int x}) {}

extension type ET3(/** Line 3 */ [final int x = 0]) {}

extension type ET4.named(/** Line 4
  */
  {required final int x}) {}
''');
        var et1 = library.extensionTypes.named('ET1');
        expect(et1.documentation, isEmpty);
        var et1c = et1.constructors.named('ET1.new');
        expect(et1c.documentation, isEmpty);
        expect(et1c.parameters.named('x').documentation, isEmpty);
        expect(et1.instanceFields.named('x').documentation, isEmpty);
        var et2 = library.extensionTypes.named('ET2');
        expect(et2.documentation, isEmpty);
        var et2c = et2.constructors.named('ET2.named');
        expect(et2c.documentation, isEmpty);
        expect(et2c.parameters.named('x').documentation, isEmpty);
        expect(et2.instanceFields.named('x').documentation, isEmpty);
        var et3 = library.extensionTypes.named('ET3');
        expect(et3.documentation, isEmpty);
        var et3c = et3.constructors.named('ET3.new');
        expect(et3c.documentation, isEmpty);
        expect(et3c.parameters.named('x').documentation, isEmpty);
        expect(et3.instanceFields.named('x').documentation, isEmpty);
        var et4 = library.extensionTypes.named('ET4');
        expect(et4.documentation, isEmpty);
        var et4c = et4.constructors.named('ET4.named');
        expect(et4c.documentation, isEmpty);
        expect(et4c.parameters.named('x').documentation, isEmpty);
        expect(et4.instanceFields.named('x').documentation, isEmpty);
      },
    );
  });
}

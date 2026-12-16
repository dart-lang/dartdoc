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
  group('PlacementParametersSettersTest', () {
    late Co19TestBase testBase;

    setUp(() async {
      testBase = Co19TestBase();
      await testBase.setUp();
    });

    // Check that doc comments placed inside a parameter list of a static setter
    // are not associated with the setter.
    test('test_staticSetterParameters1', () async {
      var library = await testBase.bootPackageWithLibrary('''
class C {
  static set foo(/// Line 1
    int x) {}

  static set bar(
    /// Line 2
    int x) {}
}
''');
      var c = library.classes.named('C');
      var foo = c.staticFields.named('foo');
      expect(foo.documentation, isEmpty);
      var bar = c.staticFields.named('bar');
      expect(bar.documentation, isEmpty);
    });

    // Check that doc comments placed inside a parameter list of a static setter
    // are ignored.
    failingTest(
      'test_staticSetterParameters2',
      reason:
          'Parameter.documentation does not ignore doc comments on '
          'non-declaring parameters (spec v1.2, §6.2.3)',
      () async {
        var library = await testBase.bootPackageWithLibrary('''
class C {
  static set foo(/// Line 1
    int x) {}

  static set bar(
    /// Line 2
    int x) {}
}
''');
        var c = library.classes.named('C');
        var foo = c.staticFields.named('foo');
        expect(foo.parameters.named('x').documentation, isEmpty);
        var bar = c.staticFields.named('bar');
        expect(bar.parameters.named('x').documentation, isEmpty);
      },
    );

    // Check that block-based doc comments placed inside a parameter list of a
    // static setter are not associated with the setter.
    test('test_blockStaticSetterParameters1', () async {
      var library = await testBase.bootPackageWithLibrary('''
class C {
  static set foo(/** Line 1 */ int x) {}

  static set bar(
    /** Line 2
     */
    int x) {}
}
''');
      var c = library.classes.named('C');
      var foo = c.staticFields.named('foo');
      expect(foo.documentation, isEmpty);
      var bar = c.staticFields.named('bar');
      expect(bar.documentation, isEmpty);
    });

    // Check that block-based doc comments placed inside a parameter list of a
    // static setter are ignored.
    failingTest(
      'test_blockStaticSetterParameters2',
      reason:
          'Parameter.documentation does not ignore doc comments on '
          'non-declaring parameters (spec v1.2, §6.2.3)',
      () async {
        var library = await testBase.bootPackageWithLibrary('''
class C {
  static set foo(/** Line 1 */ int x) {}

  static set bar(
    /** Line 2
     */
    int x) {}
}
''');
        var c = library.classes.named('C');
        var foo = c.staticFields.named('foo');
        expect(foo.parameters.named('x').documentation, isEmpty);
        var bar = c.staticFields.named('bar');
        expect(bar.parameters.named('x').documentation, isEmpty);
      },
    );

    // Check that doc comments placed inside a parameter list of an instance
    // setter are not associated with the setter.
    test('test_instanceSetterParameters1', () async {
      var library = await testBase.bootPackageWithLibrary('''
class C {
  set foo(/// Line 1
    int x) {}

  set bar(
    /// Line 2
    int x) {}
}
''');
      var c = library.classes.named('C');
      var foo = c.instanceFields.named('foo');
      expect(foo.documentation, isEmpty);
      var bar = c.instanceFields.named('bar');
      expect(bar.documentation, isEmpty);
    });

    // Check that doc comments placed inside a parameter list of an instance
    // setter are ignored.
    failingTest(
      'test_instanceSetterParameters2',
      reason:
          'Parameter.documentation does not ignore doc comments on '
          'non-declaring parameters (spec v1.2, §6.2.3)',
      () async {
        var library = await testBase.bootPackageWithLibrary('''
class C {
  set foo(/// Line 1
    int x) {}

  set bar(
    /// Line 2
    int x) {}
}
''');
        var c = library.classes.named('C');
        var foo = c.instanceFields.named('foo');
        expect(foo.parameters.named('x').documentation, isEmpty);
        var bar = c.instanceFields.named('bar');
        expect(bar.parameters.named('x').documentation, isEmpty);
      },
    );

    // Check that block-based doc comments placed inside a parameter list of an
    // instance setter are not associated with the setter.
    test('test_blockInstanceSetterParameters1', () async {
      var library = await testBase.bootPackageWithLibrary('''
class C {
  set foo(/** Line 1 */ int x) {}

  set bar(
    /** Line 2
     */
    int x) {}
}
''');
      var c = library.classes.named('C');
      var foo = c.instanceFields.named('foo');
      expect(foo.documentation, isEmpty);
      var bar = c.instanceFields.named('bar');
      expect(bar.documentation, isEmpty);
    });

    // Check that block-based doc comments placed inside a parameter list of an
    // instance setter are ignored.
    failingTest(
      'test_blockInstanceSetterParameters2',
      reason:
          'Parameter.documentation does not ignore doc comments on '
          'non-declaring parameters (spec v1.2, §6.2.3)',
      () async {
        var library = await testBase.bootPackageWithLibrary('''
class C {
  set foo(/** Line 1 */ int x) {}

  set bar(
    /** Line 2
     */
    int x) {}
}
''');
        var c = library.classes.named('C');
        var foo = c.instanceFields.named('foo');
        expect(foo.parameters.named('x').documentation, isEmpty);
        var bar = c.instanceFields.named('bar');
        expect(bar.parameters.named('x').documentation, isEmpty);
      },
    );

    // Check that doc comments placed inside a parameter list of a static setter
    // of a mixin are not associated with the setter.
    test('test_mixinStaticSetterParameters1', () async {
      var library = await testBase.bootPackageWithLibrary('''
mixin M {
  static set foo(/// Line 1
    int x) {}

  static set bar(
    /// Line 2
    int x) {}
}
''');
      var mixinM = library.mixins.named('M');
      var foo = mixinM.staticFields.named('foo');
      expect(foo.documentation, isEmpty);
      var bar = mixinM.staticFields.named('bar');
      expect(bar.documentation, isEmpty);
    });

    // Check that doc comments placed inside a parameter list of a static setter
    // of a mixin are ignored.
    failingTest(
      'test_mixinStaticSetterParameters2',
      reason:
          'Parameter.documentation does not ignore doc comments on '
          'non-declaring parameters (spec v1.2, §6.2.3)',
      () async {
        var library = await testBase.bootPackageWithLibrary('''
mixin M {
  static set foo(/// Line 1
    int x) {}

  static set bar(
    /// Line 2
    int x) {}
}
''');
        var mixinM = library.mixins.named('M');
        var foo = mixinM.staticFields.named('foo');
        expect(foo.parameters.named('x').documentation, isEmpty);
        var bar = mixinM.staticFields.named('bar');
        expect(bar.parameters.named('x').documentation, isEmpty);
      },
    );

    // Check that block-based doc comments placed inside a parameter list of a
    // static setter of a mixin are not associated with the setter.
    test('test_blockMixinStaticSetterParameters1', () async {
      var library = await testBase.bootPackageWithLibrary('''
mixin M {
  static set foo(/** Line 1 */ int x) {}

  static set bar(
    /** Line 2
     */
    int x) {}
}
''');
      var mixinM = library.mixins.named('M');
      var foo = mixinM.staticFields.named('foo');
      expect(foo.documentation, isEmpty);
      var bar = mixinM.staticFields.named('bar');
      expect(bar.documentation, isEmpty);
    });

    // Check that block-based doc comments placed inside a parameter list of a
    // static setter of a mixin are ignored.
    failingTest(
      'test_blockMixinStaticSetterParameters2',
      reason:
          'Parameter.documentation does not ignore doc comments on '
          'non-declaring parameters (spec v1.2, §6.2.3)',
      () async {
        var library = await testBase.bootPackageWithLibrary('''
mixin M {
  static set foo(/** Line 1 */ int x) {}

  static set bar(
    /** Line 2
     */
    int x) {}
}
''');
        var mixinM = library.mixins.named('M');
        var foo = mixinM.staticFields.named('foo');
        expect(foo.parameters.named('x').documentation, isEmpty);
        var bar = mixinM.staticFields.named('bar');
        expect(bar.parameters.named('x').documentation, isEmpty);
      },
    );

    // Check that doc comments placed inside a parameter list of an instance
    // setter of a mixin are not associated with the setter.
    test('test_mixinInstanceSetterParameters1', () async {
      var library = await testBase.bootPackageWithLibrary('''
mixin M {
  set foo(/// Line 1
    int x) {}

  set bar(
    /// Line 2
    int x) {}
}
''');
      var mixinM = library.mixins.named('M');
      var foo = mixinM.instanceFields.named('foo');
      expect(foo.documentation, isEmpty);
      var bar = mixinM.instanceFields.named('bar');
      expect(bar.documentation, isEmpty);
    });

    // Check that doc comments placed inside a parameter list of an instance
    // setter of a mixin are ignored.
    failingTest(
      'test_mixinInstanceSetterParameters2',
      reason:
          'Parameter.documentation does not ignore doc comments on '
          'non-declaring parameters (spec v1.2, §6.2.3)',
      () async {
        var library = await testBase.bootPackageWithLibrary('''
mixin M {
  set foo(/// Line 1
    int x) {}

  set bar(
    /// Line 2
    int x) {}
}
''');
        var mixinM = library.mixins.named('M');
        var foo = mixinM.instanceFields.named('foo');
        expect(foo.parameters.named('x').documentation, isEmpty);
        var bar = mixinM.instanceFields.named('bar');
        expect(bar.parameters.named('x').documentation, isEmpty);
      },
    );

    // Check that block-based doc comments placed inside a parameter list of an
    // instance setter of a mixin are not associated with the setter.
    test('test_blockMixinInstanceSetterParameters1', () async {
      var library = await testBase.bootPackageWithLibrary('''
mixin M {
  set foo(/** Line 1 */ int x) {}

  set bar(
    /** Line 2
     */
    int x) {}
}
''');
      var mixinM = library.mixins.named('M');
      var foo = mixinM.instanceFields.named('foo');
      expect(foo.documentation, isEmpty);
      var bar = mixinM.instanceFields.named('bar');
      expect(bar.documentation, isEmpty);
    });

    // Check that block-based doc comments placed inside a parameter list of an
    // instance setter of a mixin are ignored.
    failingTest(
      'test_blockMixinInstanceSetterParameters2',
      reason:
          'Parameter.documentation does not ignore doc comments on '
          'non-declaring parameters (spec v1.2, §6.2.3)',
      () async {
        var library = await testBase.bootPackageWithLibrary('''
mixin M {
  set foo(/** Line 1 */ int x) {}

  set bar(
    /** Line 2
     */
    int x) {}
}
''');
        var mixinM = library.mixins.named('M');
        var foo = mixinM.instanceFields.named('foo');
        expect(foo.parameters.named('x').documentation, isEmpty);
        var bar = mixinM.instanceFields.named('bar');
        expect(bar.parameters.named('x').documentation, isEmpty);
      },
    );

    // Check that doc comments placed inside a parameter list of a static setter
    // of a mixin class are not associated with the setter.
    test('test_mixinClassStaticSetterParameters1', () async {
      var library = await testBase.bootPackageWithLibrary('''
mixin class M {
  static set foo(/// Line 1
    int x) {}

  static set bar(
    /// Line 2
    int x) {}
}
''');
      var m = library.classes.named('M');
      var foo = m.staticFields.named('foo');
      expect(foo.documentation, isEmpty);
      var bar = m.staticFields.named('bar');
      expect(bar.documentation, isEmpty);
    });

    // Check that doc comments placed inside a parameter list of a static setter
    // of a mixin class are ignored.
    failingTest(
      'test_mixinClassStaticSetterParameters2',
      reason:
          'Parameter.documentation does not ignore doc comments on '
          'non-declaring parameters (spec v1.2, §6.2.3)',
      () async {
        var library = await testBase.bootPackageWithLibrary('''
mixin class M {
  static set foo(/// Line 1
    int x) {}

  static set bar(
    /// Line 2
    int x) {}
}
''');
        var m = library.classes.named('M');
        var foo = m.staticFields.named('foo');
        expect(foo.parameters.named('x').documentation, isEmpty);
        var bar = m.staticFields.named('bar');
        expect(bar.parameters.named('x').documentation, isEmpty);
      },
    );

    // Check that block-based doc comments placed inside a parameter list of a
    // static setter of a mixin class are not associated with the setter.
    test('test_blockMixinClassStaticSetterParameters1', () async {
      var library = await testBase.bootPackageWithLibrary('''
mixin class M {
  static set foo(/** Line 1 */ int x) {}

  static set bar(
    /** Line 2
     */
    int x) {}
}
''');
      var m = library.classes.named('M');
      var foo = m.staticFields.named('foo');
      expect(foo.documentation, isEmpty);
      var bar = m.staticFields.named('bar');
      expect(bar.documentation, isEmpty);
    });

    // Check that block-based doc comments placed inside a parameter list of a
    // static setter of a mixin class are ignored.
    failingTest(
      'test_blockMixinClassStaticSetterParameters2',
      reason:
          'Parameter.documentation does not ignore doc comments on '
          'non-declaring parameters (spec v1.2, §6.2.3)',
      () async {
        var library = await testBase.bootPackageWithLibrary('''
mixin class M {
  static set foo(/** Line 1 */ int x) {}

  static set bar(
    /** Line 2
     */
    int x) {}
}
''');
        var m = library.classes.named('M');
        var foo = m.staticFields.named('foo');
        expect(foo.parameters.named('x').documentation, isEmpty);
        var bar = m.staticFields.named('bar');
        expect(bar.parameters.named('x').documentation, isEmpty);
      },
    );

    // Check that doc comments placed inside a parameter list of an instance
    // setter of a mixin class are not associated with the setter.
    test('test_mixinClassInstanceSetterParameters1', () async {
      var library = await testBase.bootPackageWithLibrary('''
mixin class M {
  set foo(/// Line 1
    int x) {}

  set bar(
    /// Line 2
    int x) {}
}
''');
      var m = library.classes.named('M');
      var foo = m.instanceFields.named('foo');
      expect(foo.documentation, isEmpty);
      var bar = m.instanceFields.named('bar');
      expect(bar.documentation, isEmpty);
    });

    // Check that doc comments placed inside a parameter list of an instance
    // setter of a mixin class are ignored.
    failingTest(
      'test_mixinClassInstanceSetterParameters2',
      reason:
          'Parameter.documentation does not ignore doc comments on '
          'non-declaring parameters (spec v1.2, §6.2.3)',
      () async {
        var library = await testBase.bootPackageWithLibrary('''
mixin class M {
  set foo(/// Line 1
    int x) {}

  set bar(
    /// Line 2
    int x) {}
}
''');
        var m = library.classes.named('M');
        var foo = m.instanceFields.named('foo');
        expect(foo.parameters.named('x').documentation, isEmpty);
        var bar = m.instanceFields.named('bar');
        expect(bar.parameters.named('x').documentation, isEmpty);
      },
    );

    // Check that block-based doc comments placed inside a parameter list of an
    // instance setter of a mixin class are not associated with the setter.
    test('test_blockMixinClassInstanceSetterParameters1', () async {
      var library = await testBase.bootPackageWithLibrary('''
mixin class M {
  set foo(/** Line 1 */ int x) {}

  set bar(
    /** Line 2
     */
    int x) {}
}
''');
      var m = library.classes.named('M');
      var foo = m.instanceFields.named('foo');
      expect(foo.documentation, isEmpty);
      var bar = m.instanceFields.named('bar');
      expect(bar.documentation, isEmpty);
    });

    // Check that block-based doc comments placed inside a parameter list of an
    // instance setter of a mixin class are ignored.
    failingTest(
      'test_blockMixinClassInstanceSetterParameters2',
      reason:
          'Parameter.documentation does not ignore doc comments on '
          'non-declaring parameters (spec v1.2, §6.2.3)',
      () async {
        var library = await testBase.bootPackageWithLibrary('''
mixin class M {
  set foo(/** Line 1 */ int x) {}

  set bar(
    /** Line 2
     */
    int x) {}
}
''');
        var m = library.classes.named('M');
        var foo = m.instanceFields.named('foo');
        expect(foo.parameters.named('x').documentation, isEmpty);
        var bar = m.instanceFields.named('bar');
        expect(bar.parameters.named('x').documentation, isEmpty);
      },
    );

    // Check that doc comments placed inside a parameter list of a static setter
    // of an enum are not associated with the setter.
    test('test_enumStaticSetterParameters1', () async {
      var library = await testBase.bootPackageWithLibrary('''
enum E {
  e0;

  static set foo(/// Line 1
    int x) {}

  static set bar(
    /// Line 2
    int x) {}
}
''');
      var e = library.enums.named('E');
      var foo = e.staticFields.named('foo');
      expect(foo.documentation, isEmpty);
      var bar = e.staticFields.named('bar');
      expect(bar.documentation, isEmpty);
    });

    // Check that doc comments placed inside a parameter list of a static setter
    // of an enum are ignored.
    failingTest(
      'test_enumStaticSetterParameters2',
      reason:
          'Parameter.documentation does not ignore doc comments on '
          'non-declaring parameters (spec v1.2, §6.2.3)',
      () async {
        var library = await testBase.bootPackageWithLibrary('''
enum E {
  e0;

  static set foo(/// Line 1
    int x) {}

  static set bar(
    /// Line 2
    int x) {}
}
''');
        var e = library.enums.named('E');
        var foo = e.staticFields.named('foo');
        expect(foo.parameters.named('x').documentation, isEmpty);
        var bar = e.staticFields.named('bar');
        expect(bar.parameters.named('x').documentation, isEmpty);
      },
    );

    // Check that block-based doc comments placed inside a parameter list of a
    // static setter of an enum are not associated with the setter.
    test('test_blockEnumStaticSetterParameters1', () async {
      var library = await testBase.bootPackageWithLibrary('''
enum E {
  e0;

  static set foo(/** Line 1 */ int x) {}

  static set bar(
    /** Line 2
     */
    int x) {}
}
''');
      var e = library.enums.named('E');
      var foo = e.staticFields.named('foo');
      expect(foo.documentation, isEmpty);
      var bar = e.staticFields.named('bar');
      expect(bar.documentation, isEmpty);
    });

    // Check that block-based doc comments placed inside a parameter list of a
    // static setter of an enum are ignored.
    failingTest(
      'test_blockEnumStaticSetterParameters2',
      reason:
          'Parameter.documentation does not ignore doc comments on '
          'non-declaring parameters (spec v1.2, §6.2.3)',
      () async {
        var library = await testBase.bootPackageWithLibrary('''
enum E {
  e0;

  static set foo(/** Line 1 */ int x) {}

  static set bar(
    /** Line 2
     */
    int x) {}
}
''');
        var e = library.enums.named('E');
        var foo = e.staticFields.named('foo');
        expect(foo.parameters.named('x').documentation, isEmpty);
        var bar = e.staticFields.named('bar');
        expect(bar.parameters.named('x').documentation, isEmpty);
      },
    );

    // Check that doc comments placed inside a parameter list of an instance
    // setter of an enum are not associated with the setter.
    test('test_enumInstanceSetterParameters1', () async {
      var library = await testBase.bootPackageWithLibrary('''
enum E {
  e0;

  set foo(/// Line 1
    int x) {}

  set bar(
    /// Line 2
    int x) {}
}
''');
      var e = library.enums.named('E');
      var foo = e.instanceFields.named('foo');
      expect(foo.documentation, isEmpty);
      var bar = e.instanceFields.named('bar');
      expect(bar.documentation, isEmpty);
    });

    // Check that doc comments placed inside a parameter list of an instance
    // setter of an enum are ignored.
    failingTest(
      'test_enumInstanceSetterParameters2',
      reason:
          'Parameter.documentation does not ignore doc comments on '
          'non-declaring parameters (spec v1.2, §6.2.3)',
      () async {
        var library = await testBase.bootPackageWithLibrary('''
enum E {
  e0;

  set foo(/// Line 1
    int x) {}

  set bar(
    /// Line 2
    int x) {}
}
''');
        var e = library.enums.named('E');
        var foo = e.instanceFields.named('foo');
        expect(foo.parameters.named('x').documentation, isEmpty);
        var bar = e.instanceFields.named('bar');
        expect(bar.parameters.named('x').documentation, isEmpty);
      },
    );

    // Check that block-based doc comments placed inside a parameter list of an
    // instance setter of an enum are not associated with the setter.
    test('test_blockEnumInstanceSetterParameters1', () async {
      var library = await testBase.bootPackageWithLibrary('''
enum E {
  e0;

  set foo(/** Line 1 */ int x) {}

  set bar(
    /** Line 2
     */
    int x) {}
}
''');
      var e = library.enums.named('E');
      var foo = e.instanceFields.named('foo');
      expect(foo.documentation, isEmpty);
      var bar = e.instanceFields.named('bar');
      expect(bar.documentation, isEmpty);
    });

    // Check that block-based doc comments placed inside a parameter list of an
    // instance setter of an enum are ignored.
    failingTest(
      'test_blockEnumInstanceSetterParameters2',
      reason:
          'Parameter.documentation does not ignore doc comments on '
          'non-declaring parameters (spec v1.2, §6.2.3)',
      () async {
        var library = await testBase.bootPackageWithLibrary('''
enum E {
  e0;

  set foo(/** Line 1 */ int x) {}

  set bar(
    /** Line 2
     */
    int x) {}
}
''');
        var e = library.enums.named('E');
        var foo = e.instanceFields.named('foo');
        expect(foo.parameters.named('x').documentation, isEmpty);
        var bar = e.instanceFields.named('bar');
        expect(bar.parameters.named('x').documentation, isEmpty);
      },
    );

    // Check that doc comments placed inside a parameter list of a static setter
    // of an extension are not associated with the setter.
    test('test_extensionStaticSetterParameters1', () async {
      var library = await testBase.bootPackageWithLibrary('''
class A {}

extension Ext on A {
  static set foo(/// Line 1
    int x) {}

  static set bar(
    /// Line 2
    int x) {}
}
''');
      var ext = library.extensions.named('Ext');
      var foo = ext.staticFields.named('foo');
      expect(foo.documentation, isEmpty);
      var bar = ext.staticFields.named('bar');
      expect(bar.documentation, isEmpty);
    });

    // Check that doc comments placed inside a parameter list of a static setter
    // of an extension are ignored.
    failingTest(
      'test_extensionStaticSetterParameters2',
      reason:
          'Parameter.documentation does not ignore doc comments on '
          'non-declaring parameters (spec v1.2, §6.2.3)',
      () async {
        var library = await testBase.bootPackageWithLibrary('''
class A {}

extension Ext on A {
  static set foo(/// Line 1
    int x) {}

  static set bar(
    /// Line 2
    int x) {}
}
''');
        var ext = library.extensions.named('Ext');
        var foo = ext.staticFields.named('foo');
        expect(foo.parameters.named('x').documentation, isEmpty);
        var bar = ext.staticFields.named('bar');
        expect(bar.parameters.named('x').documentation, isEmpty);
      },
    );

    // Check that block-based doc comments placed inside a parameter list of a
    // static setter of an extension are not associated with the setter.
    test('test_blockExtensionStaticSetterParameters1', () async {
      var library = await testBase.bootPackageWithLibrary('''
class A {}

extension Ext on A {
  static set foo(/** Line 1 */ int x) {}

  static set bar(
    /** Line 2
     */
    int x) {}
}
''');
      var ext = library.extensions.named('Ext');
      var foo = ext.staticFields.named('foo');
      expect(foo.documentation, isEmpty);
      var bar = ext.staticFields.named('bar');
      expect(bar.documentation, isEmpty);
    });

    // Check that block-based doc comments placed inside a parameter list of a
    // static setter of an extension are ignored.
    failingTest(
      'test_blockExtensionStaticSetterParameters2',
      reason:
          'Parameter.documentation does not ignore doc comments on '
          'non-declaring parameters (spec v1.2, §6.2.3)',
      () async {
        var library = await testBase.bootPackageWithLibrary('''
class A {}

extension Ext on A {
  static set foo(/** Line 1 */ int x) {}

  static set bar(
    /** Line 2
     */
    int x) {}
}
''');
        var ext = library.extensions.named('Ext');
        var foo = ext.staticFields.named('foo');
        expect(foo.parameters.named('x').documentation, isEmpty);
        var bar = ext.staticFields.named('bar');
        expect(bar.parameters.named('x').documentation, isEmpty);
      },
    );

    // Check that doc comments placed inside a parameter list of an instance
    // setter of an extension are not associated with the setter.
    test('test_extensionInstanceSetterParameters1', () async {
      var library = await testBase.bootPackageWithLibrary('''
class A {}

extension Ext on A {
  set foo(/// Line 1
    int x) {}

  set bar(
    /// Line 2
    int x) {}
}
''');
      var ext = library.extensions.named('Ext');
      var foo = ext.instanceFields.named('foo');
      expect(foo.documentation, isEmpty);
      var bar = ext.instanceFields.named('bar');
      expect(bar.documentation, isEmpty);
    });

    // Check that doc comments placed inside a parameter list of an instance
    // setter of an extension are ignored.
    failingTest(
      'test_extensionInstanceSetterParameters2',
      reason:
          'Parameter.documentation does not ignore doc comments on '
          'non-declaring parameters (spec v1.2, §6.2.3)',
      () async {
        var library = await testBase.bootPackageWithLibrary('''
class A {}

extension Ext on A {
  set foo(/// Line 1
    int x) {}

  set bar(
    /// Line 2
    int x) {}
}
''');
        var ext = library.extensions.named('Ext');
        var foo = ext.instanceFields.named('foo');
        expect(foo.parameters.named('x').documentation, isEmpty);
        var bar = ext.instanceFields.named('bar');
        expect(bar.parameters.named('x').documentation, isEmpty);
      },
    );

    // Check that block-based doc comments placed inside a parameter list of an
    // instance setter of an extension are not associated with the setter.
    test('test_blockExtensionInstanceSetterParameters1', () async {
      var library = await testBase.bootPackageWithLibrary('''
class A {}

extension Ext on A {
  set foo(/** Line 1 */ int x) {}

  set bar(
    /** Line 2
     */
    int x) {}
}
''');
      var ext = library.extensions.named('Ext');
      var foo = ext.instanceFields.named('foo');
      expect(foo.documentation, isEmpty);
      var bar = ext.instanceFields.named('bar');
      expect(bar.documentation, isEmpty);
    });

    // Check that block-based doc comments placed inside a parameter list of an
    // instance setter of an extension are ignored.
    failingTest(
      'test_blockExtensionInstanceSetterParameters2',
      reason:
          'Parameter.documentation does not ignore doc comments on '
          'non-declaring parameters (spec v1.2, §6.2.3)',
      () async {
        var library = await testBase.bootPackageWithLibrary('''
class A {}

extension Ext on A {
  set foo(/** Line 1 */ int x) {}

  set bar(
    /** Line 2
     */
    int x) {}
}
''');
        var ext = library.extensions.named('Ext');
        var foo = ext.instanceFields.named('foo');
        expect(foo.parameters.named('x').documentation, isEmpty);
        var bar = ext.instanceFields.named('bar');
        expect(bar.parameters.named('x').documentation, isEmpty);
      },
    );

    // Check that doc comments placed inside a parameter list of a static setter
    // of an extension type are not associated with the setter.
    test('test_extensionTypeStaticSetterParameters1', () async {
      var library = await testBase.bootPackageWithLibrary('''
extension type ET(int v) {
  static set foo(/// Line 1
    int x) {}

  static set bar(
    /// Line 2
    int x) {}
}
''');
      var et = library.extensionTypes.named('ET');
      var foo = et.staticFields.named('foo');
      expect(foo.documentation, isEmpty);
      var bar = et.staticFields.named('bar');
      expect(bar.documentation, isEmpty);
    });

    // Check that doc comments placed inside a parameter list of a static setter
    // of an extension type are ignored.
    failingTest(
      'test_extensionTypeStaticSetterParameters2',
      reason:
          'Parameter.documentation does not ignore doc comments on '
          'non-declaring parameters (spec v1.2, §6.2.3)',
      () async {
        var library = await testBase.bootPackageWithLibrary('''
extension type ET(int v) {
  static set foo(/// Line 1
    int x) {}

  static set bar(
    /// Line 2
    int x) {}
}
''');
        var et = library.extensionTypes.named('ET');
        var foo = et.staticFields.named('foo');
        expect(foo.parameters.named('x').documentation, isEmpty);
        var bar = et.staticFields.named('bar');
        expect(bar.parameters.named('x').documentation, isEmpty);
      },
    );

    // Check that block-based doc comments placed inside a parameter list of a
    // static setter of an extension type are not associated with the setter.
    test('test_blockExtensionTypeStaticSetterParameters1', () async {
      var library = await testBase.bootPackageWithLibrary('''
extension type ET(int v) {
  static set foo(/** Line 1 */ int x) {}

  static set bar(
    /** Line 2
     */
    int x) {}
}
''');
      var et = library.extensionTypes.named('ET');
      var foo = et.staticFields.named('foo');
      expect(foo.documentation, isEmpty);
      var bar = et.staticFields.named('bar');
      expect(bar.documentation, isEmpty);
    });

    // Check that block-based doc comments placed inside a parameter list of a
    // static setter of an extension type are ignored.
    failingTest(
      'test_blockExtensionTypeStaticSetterParameters2',
      reason:
          'Parameter.documentation does not ignore doc comments on '
          'non-declaring parameters (spec v1.2, §6.2.3)',
      () async {
        var library = await testBase.bootPackageWithLibrary('''
extension type ET(int v) {
  static set foo(/** Line 1 */ int x) {}

  static set bar(
    /** Line 2
     */
    int x) {}
}
''');
        var et = library.extensionTypes.named('ET');
        var foo = et.staticFields.named('foo');
        expect(foo.parameters.named('x').documentation, isEmpty);
        var bar = et.staticFields.named('bar');
        expect(bar.parameters.named('x').documentation, isEmpty);
      },
    );

    // Check that doc comments placed inside a parameter list of an instance
    // setter of an extension type are not associated with the setter.
    test('test_extensionTypeInstanceSetterParameters1', () async {
      var library = await testBase.bootPackageWithLibrary('''
extension type ET(int v) {
  set foo(/// Line 1
    int x) {}

  set bar(
    /// Line 2
    int x) {}
}
''');
      var et = library.extensionTypes.named('ET');
      var foo = et.instanceFields.named('foo');
      expect(foo.documentation, isEmpty);
      var bar = et.instanceFields.named('bar');
      expect(bar.documentation, isEmpty);
    });

    // Check that doc comments placed inside a parameter list of an instance
    // setter of an extension type are ignored.
    failingTest(
      'test_extensionTypeInstanceSetterParameters2',
      reason:
          'Parameter.documentation does not ignore doc comments on '
          'non-declaring parameters (spec v1.2, §6.2.3)',
      () async {
        var library = await testBase.bootPackageWithLibrary('''
extension type ET(int v) {
  set foo(/// Line 1
    int x) {}

  set bar(
    /// Line 2
    int x) {}
}
''');
        var et = library.extensionTypes.named('ET');
        var foo = et.instanceFields.named('foo');
        expect(foo.parameters.named('x').documentation, isEmpty);
        var bar = et.instanceFields.named('bar');
        expect(bar.parameters.named('x').documentation, isEmpty);
      },
    );

    // Check that block-based doc comments placed inside a parameter list of an
    // instance setter of an extension type are not associated with the setter.
    test('test_blockExtensionTypeInstanceSetterParameters1', () async {
      var library = await testBase.bootPackageWithLibrary('''
extension type ET(int v) {
  set foo(/** Line 1 */ int x) {}

  set bar(
    /** Line 2
     */
    int x) {}
}
''');
      var et = library.extensionTypes.named('ET');
      var foo = et.instanceFields.named('foo');
      expect(foo.documentation, isEmpty);
      var bar = et.instanceFields.named('bar');
      expect(bar.documentation, isEmpty);
    });

    // Check that block-based doc comments placed inside a parameter list of an
    // instance setter of an extension type are ignored.
    failingTest(
      'test_blockExtensionTypeInstanceSetterParameters2',
      reason:
          'Parameter.documentation does not ignore doc comments on '
          'non-declaring parameters (spec v1.2, §6.2.3)',
      () async {
        var library = await testBase.bootPackageWithLibrary('''
extension type ET(int v) {
  set foo(/** Line 1 */ int x) {}

  set bar(
    /** Line 2
     */
    int x) {}
}
''');
        var et = library.extensionTypes.named('ET');
        var foo = et.instanceFields.named('foo');
        expect(foo.parameters.named('x').documentation, isEmpty);
        var bar = et.instanceFields.named('bar');
        expect(bar.parameters.named('x').documentation, isEmpty);
      },
    );
  });
}

// Copyright (c) 2026, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion Doc comments are associated with the declaration that immediately
/// follows them. They are only considered valid when placed directly before the
/// following types of declarations:
/// ...
/// - class
/// - mixin
/// - enum
/// - extension
/// - extension type
/// - typedef
/// - Top-level functions
/// - Top-level variables
/// - Top-level getters or setters
/// @author sgrekhov22@gmail.com

library;

import 'package:test/test.dart';

import '../src/utils.dart';
import 'co19_test_base.dart';

void main() {
  // Verifies that a doc comment is valid only when it appears in a location
  // permitted by the specification. Doc comments in all other locations must be
  // ignored.
  group('PlacementTest', () {
    late Co19TestBase testBase;

    setUp(() async {
      testBase = Co19TestBase();
      await testBase.setUp();
    });

    // Check that doc comments can be recognized before a class.
    test('test_beforeClass1', () async {
      var library = await testBase.bootPackageWithLibrary('''
/// Line 1
class C { /// Line 2
/// Line 3
}
/// Line 4
''');
      var c = library.classes.named('C');
      expect(c.documentation, 'Line 1');
    });

    // Check that block-based doc comments can be recognized before a class.
    test('test_beforeClass2', () async {
      var library = await testBase.bootPackageWithLibrary('''
/** Line 1
 */
class C { /** Line 2 */
/** Line 3
 */
}
/** Line 4
 */
''');
      var c = library.classes.named('C');
      expect(c.documentation, 'Line 1');
    });

    // Check that doc comments can be recognized before a private class.
    test('test_beforeClass3', () async {
      var library = await testBase.bootPackageWithLibrary('''
/// Line 1
class _C { /// Line 2
/// Line 3
}
/// Line 4
''');
      var c = library.classes.named('_C');
      expect(c.documentation, 'Line 1');
    });

    // Check that block-based doc comments can be recognized before a private
    // class.
    test('test_beforeClass4', () async {
      var library = await testBase.bootPackageWithLibrary('''
/** Line 1
 */
class _C { /** Line 2 */
/** Line 3
 */
}
/** Line 4
 */
''');
      var c = library.classes.named('_C');
      expect(c.documentation, 'Line 1');
    });

    // Check that doc comments can be recognized before a mixin.
    test('test_beforeMixin1', () async {
      var library = await testBase.bootPackageWithLibrary('''
/// Line 1
mixin M { /// Line 2
/// Line 3
}
/// Line 4
''');
      var m = library.mixins.named('M');
      expect(m.documentation, 'Line 1');
    });

    // Check that block-based doc comments can be recognized before a mixin.
    test('test_beforeMixin2', () async {
      var library = await testBase.bootPackageWithLibrary('''
/** Line 1
 */
mixin M { /** Line 2 */
/** Line 3
 */
}
/** Line 4
 */
''');
      var m = library.mixins.named('M');
      expect(m.documentation, 'Line 1');
    });

    // Check that doc comments can be recognized before a private mixin.
    test('test_beforeMixin3', () async {
      var library = await testBase.bootPackageWithLibrary('''
/// Line 1
mixin _M { /// Line 2
/// Line 3
}
/// Line 4
''');
      var m = library.mixins.named('_M');
      expect(m.documentation, 'Line 1');
    });

    // Check that block-based doc comments can be recognized before a private
    // mixin.
    test('test_beforeMixin4', () async {
      var library = await testBase.bootPackageWithLibrary('''
/** Line 1
 */
mixin _M { /** Line 2 */
/** Line 3
 */
}
/** Line 4
 */
''');
      var m = library.mixins.named('_M');
      expect(m.documentation, 'Line 1');
    });

    // Check that doc comments can be recognized before an enum.
    test('test_beforeEnum1', () async {
      var library = await testBase.bootPackageWithLibrary('''
/// Line 1
enum E { /// Line 2
  e0;
/// Line 3
}
/// Line 4
''');
      var e = library.enums.named('E');
      expect(e.documentation, 'Line 1');
    });

    // Check that block-based doc comments can be recognized before an enum.
    test('test_beforeEnum2', () async {
      var library = await testBase.bootPackageWithLibrary('''
/** Line 1
 */
enum E { /** Line 2 */
  e0;
/** Line 3
 */
}
/** Line 4
 */
''');
      var e = library.enums.named('E');
      expect(e.documentation, 'Line 1');
    });

    // Check that doc comments can be recognized before a private enum.
    test('test_beforeEnum3', () async {
      var library = await testBase.bootPackageWithLibrary('''
/// Line 1
enum _E { /// Line 2
  e0;
/// Line 3
}
/// Line 4
''');
      var e = library.enums.named('_E');
      expect(e.documentation, 'Line 1');
    });

    // Check that block-based doc comments can be recognized before a private
    // enum.
    test('test_beforeEnum4', () async {
      var library = await testBase.bootPackageWithLibrary('''
/** Line 1
 */
enum _E { /** Line 2 */
  e0;
/** Line 3
 */
}
/** Line 4
 */
''');
      var e = library.enums.named('_E');
      expect(e.documentation, 'Line 1');
    });

    // Check that doc comments can be recognized before an extension.
    test('test_beforeExtension1', () async {
      var library = await testBase.bootPackageWithLibrary('''
class A {}
    
/// Line 1
extension Ext { /// Line 2
/// Line 3
}
/// Line 4
''');
      var ext = library.extensions.named('Ext');
      expect(ext.documentation, 'Line 1');
    });

    // Check that block-based doc comments can be recognized before an extension.
    test('test_beforeExtension2', () async {
      var library = await testBase.bootPackageWithLibrary('''
class A {}
    
/** Line 1
 */
extension Ext { /** Line 2 */
/** Line 3
 */
}
/** Line 4
 */
''');
      var ext = library.extensions.named('Ext');
      expect(ext.documentation, 'Line 1');
    });

    // Check that doc comments can be recognized before a private extension.
    test('test_beforeExtension3', () async {
      var library = await testBase.bootPackageWithLibrary('''
class A {}
    
/// Line 1
extension _Ext { /// Line 2
/// Line 3
}
/// Line 4
''');
      var ext = library.extensions.named('_Ext');
      expect(ext.documentation, 'Line 1');
    });

    // Check that block-based doc comments can be recognized before a private
    // extension.
    test('test_beforeExtension4', () async {
      var library = await testBase.bootPackageWithLibrary('''
class A {}
    
/** Line 1
 */
extension _Ext { /** Line 2 */
/** Line 3
 */
}
/** Line 4
 */
''');
      var ext = library.extensions.named('_Ext');
      expect(ext.documentation, 'Line 1');
    });

    // Check that doc comments can be recognized before an extension type.
    test('test_beforeExtensionType1', () async {
      var library = await testBase.bootPackageWithLibrary('''
/// Line 1
extension type ET(int _) { /// Line 2
/// Line 3
}
/// Line 4
''');
      var et = library.extensionTypes.named('ET');
      expect(et.documentation, 'Line 1');
    });

    // Check that block-based doc comments can be recognized before an extension
    // type.
    test('test_beforeExtensionType2', () async {
      var library = await testBase.bootPackageWithLibrary('''
/** Line 1
 */
extension type ET(int _) { /** Line 2 */
/** Line 3
 */
}
/** Line 4
 */
''');
      var et = library.extensionTypes.named('ET');
      expect(et.documentation, 'Line 1');
    });

    // Check that doc comments can be recognized before a private extension type.
    test('test_beforeExtensionType3', () async {
      var library = await testBase.bootPackageWithLibrary('''
/// Line 1
extension type _ET(int _) { /// Line 2
/// Line 3
}
/// Line 4
''');
      var et = library.extensionTypes.named('_ET');
      expect(et.documentation, 'Line 1');
    });

    // Check that block-based doc comments can be recognized before a private
    // extension type.
    test('test_beforeExtensionType4', () async {
      var library = await testBase.bootPackageWithLibrary('''
/** Line 1
 */
extension type _ET(int _) { /** Line 2 */
/** Line 3
 */
}
/** Line 4
 */
''');
      var et = library.extensionTypes.named('_ET');
      expect(et.documentation, 'Line 1');
    });

    // Check that doc comments can be recognized before a typedef.
    test('test_beforeTypedef1', () async {
      var library = await testBase.bootPackageWithLibrary('''
/// Line 1
typedef IntAlias = int; /// Line 2
/// Line 3
''');
      var td = library.typedefs.named('IntAlias');
      expect(td.documentation, 'Line 1');
    });

    // Check that block-based doc comments can be recognized before a typedef.
    test('test_beforeTypedef2', () async {
      var library = await testBase.bootPackageWithLibrary('''
/** Line 1
 */
typedef IntAlias = int; /** Line 2 */
/** Line 3
 */
''');
      var td = library.typedefs.named('IntAlias');
      expect(td.documentation, 'Line 1');
    });

    // Check that doc comments can be recognized before a private typedef.
    test('test_beforeTypedef3', () async {
      var library = await testBase.bootPackageWithLibrary('''
/// Line 1
typedef _IntAlias = int; /// Line 2
/// Line 3
''');
      var td = library.typedefs.named('_IntAlias');
      expect(td.documentation, 'Line 1');
    });

    // Check that block-based doc comments can be recognized before a private
    // typedef.
    test('test_beforeTypedef4', () async {
      var library = await testBase.bootPackageWithLibrary('''
/** Line 1
 */
typedef _IntAlias = int; /** Line 2 */
/** Line 3
 */
''');
      var td = library.typedefs.named('_IntAlias');
      expect(td.documentation, 'Line 1');
    });

    // Check that doc comments can be recognized before an old-fashioned typedef.
    //
    // Old-style typedefs become an error in Dart 4.0
    // (dart-lang/language#2901), so this test pins a 3.x language version.
    test('test_beforeTypedef5', () async {
      var library = await testBase.bootPackageWithLibrary('''
/// Line 1
typedef void Foo(); /// Line 2
/// Line 3
''', libraryPreamble: '// @dart=3.15');
      var td = library.typedefs.named('Foo');
      expect(td.documentation, 'Line 1');
    });

    // Check that block-based doc comments can be recognized before an
    // old-fashioned typedef.
    //
    // Old-style typedefs become an error in Dart 4.0
    // (dart-lang/language#2901), so this test pins a 3.x language version.
    test('test_beforeTypedef6', () async {
      var library = await testBase.bootPackageWithLibrary('''
/** Line 1
 */
typedef void Foo(); /** Line 2 */
/** Line 3
 */
''', libraryPreamble: '// @dart=3.15');
      var td = library.typedefs.named('Foo');
      expect(td.documentation, 'Line 1');
    });

    // Check that doc comments can be recognized before an old-fashioned private
    // typedef.
    test('test_beforeTypedef7', () async {
      var library = await testBase.bootPackageWithLibrary('''
/// Line 1
typedef void _Foo(); /// Line 2
/// Line 3
''', libraryPreamble: '// @dart=3.15');
      var td = library.typedefs.named('_Foo');
      expect(td.documentation, 'Line 1');
    });

    // Check that block-based doc comments can be recognized before an
    // old-fashioned private typedef.
    test('test_beforeTypedef8', () async {
      var library = await testBase.bootPackageWithLibrary('''
/** Line 1
 */
typedef void _Foo(); /** Line 2 */
/** Line 3
 */
''', libraryPreamble: '// @dart=3.15');
      var td = library.typedefs.named('_Foo');
      expect(td.documentation, 'Line 1');
    });

    // Check that doc comments can be recognized before a top-level function.
    test('test_beforeFunction1', () async {
      var library = await testBase.bootPackageWithLibrary('''
/// Line 1
void foo() { /// Line 2
/// Line 3
}
/// Line 4
''');
      var f = library.functions.named('foo');
      expect(f.documentation, 'Line 1');
    });

    // Check that block-based doc comments can be recognized before a top-level
    // function.
    test('test_beforeFunction2', () async {
      var library = await testBase.bootPackageWithLibrary('''
/** Line 1
 */
void foo() { /** Line 2 */
/** Line 3
 */
}
/** Line 4
 */
''');
      var f = library.functions.named('foo');
      expect(f.documentation, 'Line 1');
    });

    // Check that doc comments can be recognized before a private top-level
    // function.
    test('test_beforeFunction3', () async {
      var library = await testBase.bootPackageWithLibrary('''
/// Line 1
void _foo() { /// Line 2
/// Line 3
}
/// Line 4
''');
      var f = library.functions.named('_foo');
      expect(f.documentation, 'Line 1');
    });

    // Check that block-based doc comments can be recognized before a private
    // top-level function.
    test('test_beforeFunction4', () async {
      var library = await testBase.bootPackageWithLibrary('''
/** Line 1
 */
void _foo() { /** Line 2 */
/** Line 3
 */
}
/** Line 4
 */
''');
      var f = library.functions.named('_foo');
      expect(f.documentation, 'Line 1');
    });

    // Check that doc comments can be recognized before a variable.
    test('test_beforeVariable1', () async {
      var library = await testBase.bootPackageWithLibrary('''
/// Line 1
int x = 0; /// Line 2
/// Line 3
''');
      var v = library.properties.named('x');
      expect(v.documentation, 'Line 1');
    });

    // Check that block-based doc comments can be recognized before a variable.
    test('test_beforeVariable2', () async {
      var library = await testBase.bootPackageWithLibrary('''
/** Line 1
 */
int x = 0; /** Line 2 */
/** Line 3
 */
''');
      var v = library.properties.named('x');
      expect(v.documentation, 'Line 1');
    });

    // Check that doc comments can be recognized before a private variable.
    test('test_beforeVariable3', () async {
      var library = await testBase.bootPackageWithLibrary('''
/// Line 1
int _x = 0; /// Line 2
/// Line 3
''');
      var v = library.properties.named('_x');
      expect(v.documentation, 'Line 1');
    });

    // Check that block-based doc comments can be recognized before a private
    // variable.
    test('test_beforeVariable4', () async {
      var library = await testBase.bootPackageWithLibrary('''
/** Line 1
 */
int _x = 0; /** Line 2 */
/** Line 3
 */
''');
      var v = library.properties.named('_x');
      expect(v.documentation, 'Line 1');
    });

    // Check that doc comments can be recognized before a final variable.
    test('test_beforeVariable5', () async {
      var library = await testBase.bootPackageWithLibrary('''
/// Line 1
final int x = 0; /// Line 2
/// Line 3
''');
      var v = library.properties.named('x');
      expect(v.documentation, 'Line 1');
    });

    // Check that block-based doc comments can be recognized before a final
    // variable.
    test('test_beforeVariable6', () async {
      var library = await testBase.bootPackageWithLibrary('''
/** Line 1
 */
final int x = 0; /** Line 2 */
/** Line 3
 */
''');
      var v = library.properties.named('x');
      expect(v.documentation, 'Line 1');
    });

    // Check that doc comments can be recognized before a private final variable.
    test('test_beforeVariable7', () async {
      var library = await testBase.bootPackageWithLibrary('''
/// Line 1
final int _x = 0; /// Line 2
/// Line 3
''');
      var v = library.properties.named('_x');
      expect(v.documentation, 'Line 1');
    });

    // Check that block-based doc comments can be recognized before a private
    // final variable.
    test('test_beforeVariable8', () async {
      var library = await testBase.bootPackageWithLibrary('''
/** Line 1
 */
final int _x = 0; /** Line 2 */
/** Line 3
 */
''');
      var v = library.properties.named('_x');
      expect(v.documentation, 'Line 1');
    });

    // Check that doc comments can be recognized before a late variable.
    test('test_beforeVariable9', () async {
      var library = await testBase.bootPackageWithLibrary('''
/// Line 1
late int x; /// Line 2
/// Line 3
''');
      var v = library.properties.named('x');
      expect(v.documentation, 'Line 1');
    });

    // Check that block-based doc comments can be recognized before a late
    // variable.
    test('test_beforeVariable10', () async {
      var library = await testBase.bootPackageWithLibrary('''
/** Line 1
 */
late int x = 0; /** Line 2 */
/** Line 3
 */
''');
      var v = library.properties.named('x');
      expect(v.documentation, 'Line 1');
    });

    // Check that doc comments can be recognized before a private late variable.
    test('test_beforeVariable11', () async {
      var library = await testBase.bootPackageWithLibrary('''
/// Line 1
late int _x; /// Line 2
/// Line 3
''');
      var v = library.properties.named('_x');
      expect(v.documentation, 'Line 1');
    });

    // Check that block-based doc comments can be recognized before a private
    // late variable.
    test('test_beforeVariable12', () async {
      var library = await testBase.bootPackageWithLibrary('''
/** Line 1
 */
late int _x = 0; /** Line 2 */
/** Line 3
 */
''');
      var v = library.properties.named('_x');
      expect(v.documentation, 'Line 1');
    });

    // Check that doc comments can be recognized before a late final variable.
    test('test_beforeVariable13', () async {
      var library = await testBase.bootPackageWithLibrary('''
/// Line 1
late final int x; /// Line 2
/// Line 3
''');
      var v = library.properties.named('x');
      expect(v.documentation, 'Line 1');
    });

    // Check that block-based doc comments can be recognized before a late final
    // variable.
    test('test_beforeVariable14', () async {
      var library = await testBase.bootPackageWithLibrary('''
/** Line 1
 */
late final int x = 0; /** Line 2 */
/** Line 3
 */
''');
      var v = library.properties.named('x');
      expect(v.documentation, 'Line 1');
    });

    // Check that doc comments can be recognized before a private late final
    // variable.
    test('test_beforeVariable15', () async {
      var library = await testBase.bootPackageWithLibrary('''
/// Line 1
late final int _x; /// Line 2
/// Line 3
''');
      var v = library.properties.named('_x');
      expect(v.documentation, 'Line 1');
    });

    // Check that block-based doc comments can be recognized before a private
    // late final variable.
    test('test_beforeVariable16', () async {
      var library = await testBase.bootPackageWithLibrary('''
/** Line 1
 */
late final int _x = 0; /** Line 2 */
/** Line 3
 */
''');
      var v = library.properties.named('_x');
      expect(v.documentation, 'Line 1');
    });

    // Check that doc comments can be recognized before a constant.
    test('test_beforeVariable17', () async {
      var library = await testBase.bootPackageWithLibrary('''
/// Line 1
const x = 42; /// Line 2
/// Line 3
''');
      var v = library.constants.named('x');
      expect(v.documentation, 'Line 1');
    });

    // Check that block-based doc comments can be recognized before a constant.
    test('test_beforeVariable18', () async {
      var library = await testBase.bootPackageWithLibrary('''
/** Line 1
 */
const x = 0; /** Line 2 */
/** Line 3
 */
''');
      var v = library.constants.named('x');
      expect(v.documentation, 'Line 1');
    });

    // Check that doc comments can be recognized before a private constant.
    test('test_beforeVariable19', () async {
      var library = await testBase.bootPackageWithLibrary('''
/// Line 1
const _x = 42; /// Line 2
/// Line 3
''');
      var v = library.constants.named('_x');
      expect(v.documentation, 'Line 1');
    });

    // Check that block-based doc comments can be recognized before a private
    // constant.
    test('test_beforeVariable20', () async {
      var library = await testBase.bootPackageWithLibrary('''
/** Line 1
 */
const _x = 0; /** Line 2 */
/** Line 3
 */
''');
      var v = library.constants.named('_x');
      expect(v.documentation, 'Line 1');
    });

    // Check that doc comments can be recognized before a getter.
    test('test_beforeGetter1', () async {
      var library = await testBase.bootPackageWithLibrary('''
/// Line 1
int get g => 0; /// Line 2
/// Line 3
''');
      var g = library.properties.named('g');
      expect(g.documentation, 'Line 1');
    });

    // Check that block-based doc comments can be recognized before a getter.
    test('test_beforeGetter2', () async {
      var library = await testBase.bootPackageWithLibrary('''
/** Line 1
 */
int get g => 0; /** Line 2 */
/** Line 3
 */
''');
      var g = library.properties.named('g');
      expect(g.documentation, 'Line 1');
    });

    // Check that doc comments can be recognized before a getter.
    test('test_beforeGetter3', () async {
      var library = await testBase.bootPackageWithLibrary('''
/// Line 1
int get _g => 0; /// Line 2
/// Line 3
''');
      var g = library.properties.named('_g');
      // dartdoc does not surface docs of private accessors on the property
      // (see #4185), so check the accessor directly.
      expect(g.getter!.documentation, 'Line 1');
    });

    // Check that block-based doc comments can be recognized before a getter.
    test('test_beforeGetter4', () async {
      var library = await testBase.bootPackageWithLibrary('''
/** Line 1
 */
int get _g => 0; /** Line 2 */
/** Line 3
 */
''');
      var g = library.properties.named('_g');
      // dartdoc does not surface docs of private accessors on the property
      // (see #4185), so check the accessor directly.
      expect(g.getter!.documentation, 'Line 1');
    });

    // Check that doc comments can be recognized before a setter.
    test('test_beforeSetter1', () async {
      var library = await testBase.bootPackageWithLibrary('''
/// Line 1
void set s(int _) { /// Line 2
/// Line 3
}
/// Line 4
''');
      var s = library.properties.named('s');
      expect(s.documentation, 'Line 1');
    });

    // Check that block-based doc comments can be recognized before a setter.
    test('test_beforeSetter2', () async {
      var library = await testBase.bootPackageWithLibrary('''
/** Line 1
 */
void set s(int _) { /** Line 2 */
/** Line 3
 */
}
/** Line 4
 */
''');
      var s = library.properties.named('s');
      expect(s.documentation, 'Line 1');
    });

    // Check that doc comments can be recognized before a setter.
    test('test_beforeSetter3', () async {
      var library = await testBase.bootPackageWithLibrary('''
/// Line 1
void set _s(int _) { /// Line 2
/// Line 3
}
/// Line 4
''');
      var s = library.properties.named('_s');
      // dartdoc does not surface docs of private accessors on the property
      // (see #4185), so check the accessor directly.
      expect(s.setter!.documentation, 'Line 1');
    });

    // Check that block-based doc comments can be recognized before a setter.
    test('test_beforeSetter4', () async {
      var library = await testBase.bootPackageWithLibrary('''
/** Line 1
 */
void set _s(int _) { /** Line 2 */
/** Line 3
 */
}
/** Line 4
 */
''');
      var s = library.properties.named('_s');
      // dartdoc does not surface docs of private accessors on the property
      // (see #4185), so check the accessor directly.
      expect(s.setter!.documentation, 'Line 1');
    });

    // Check that doc comments can be recognized before a class named `index`.
    // The documentation page of such a class must not conflict with the
    // `index.html` page of the library.
    test('test_beforeClassNamedIndex', () async {
      var library = await testBase.bootPackageWithLibrary('''
/// Line 1
class index {}
''');
      var index = library.classes.named('index');
      expect(index.documentation, 'Line 1');
      expect(index.fileName, 'index-class.html');
    });

    // Check that doc comments can be recognized before a mixin class named
    // `index`. The documentation page of such a mixin class must not conflict
    // with the `index.html` page of the library.
    test('test_beforeMixinClassNamedIndex', () async {
      var library = await testBase.bootPackageWithLibrary('''
/// Line 1
mixin class index {}
''');
      var index = library.classes.named('index');
      expect(index.documentation, 'Line 1');
      expect(index.fileName, 'index-class.html');
    });

    // Check that doc comments can be recognized before a mixin named `index`.
    // The documentation page of such a mixin must not conflict with the
    // `index.html` page of the library.
    test('test_beforeMixinNamedIndex', () async {
      var library = await testBase.bootPackageWithLibrary('''
/// Line 1
mixin index {}
''');
      var index = library.mixins.named('index');
      expect(index.documentation, 'Line 1');
      expect(index.fileName, 'index-mixin.html');
    });

    // Check that doc comments can be recognized before an enum named `index`.
    // The documentation page of such an enum must not conflict with the
    // `index.html` page of the library.
    test('test_beforeEnumNamedIndex', () async {
      var library = await testBase.bootPackageWithLibrary('''
/// Line 1
enum index { e0 }
''');
      var index = library.enums.named('index');
      expect(index.documentation, 'Line 1');
      expect(index.fileName, 'index-enum.html');
    });

    // Check that doc comments can be recognized before an extension named
    // `index`. The documentation page of such an extension must not conflict
    // with the `index.html` page of the library.
    failingTest('test_beforeExtensionNamedIndex',
        reason: 'https://github.com/dart-lang/dartdoc/issues/4374', () async {
      var library = await testBase.bootPackageWithLibrary('''
/// Line 1
extension index on int {}
''');
      var index = library.extensions.named('index');
      expect(index.documentation, 'Line 1');
      expect(index.fileName, 'index-extension.html');
    });

    // Check that doc comments can be recognized before an extension type named
    // `index`. The documentation page of such an extension type must not
    // conflict with the `index.html` page of the library.
    test('test_beforeExtensionTypeNamedIndex', () async {
      var library = await testBase.bootPackageWithLibrary('''
/// Line 1
extension type index(int _) {}
''');
      var index = library.extensionTypes.named('index');
      expect(index.documentation, 'Line 1');
      expect(index.fileName, 'index-extension-type.html');
    });

    // Check that doc comments can be recognized before a typedef named `index`.
    // The documentation page of such a typedef must not conflict with the
    // `index.html` page of the library.
    test('test_beforeTypedefNamedIndex', () async {
      var library = await testBase.bootPackageWithLibrary('''
/// Line 1
typedef index = int;
''');
      var index = library.typedefs.named('index');
      expect(index.documentation, 'Line 1');
      expect(index.fileName, 'index-typedef.html');
    });

    // Check that doc comments can be recognized before a top-level function
    // named `index`. The documentation page of such a function must not
    // conflict with the `index.html` page of the library.
    test('test_beforeFunctionNamedIndex', () async {
      var library = await testBase.bootPackageWithLibrary('''
/// Line 1
void index() {}
''');
      var index = library.functions.named('index');
      expect(index.documentation, 'Line 1');
      expect(index.fileName, 'index-function.html');
    });

    // Check that doc comments can be recognized before a variable named
    // `index`. The documentation page of such a variable must not conflict
    // with the `index.html` page of the library.
    test('test_beforeVariableNamedIndex', () async {
      var library = await testBase.bootPackageWithLibrary('''
/// Line 1
int index = 0;
''');
      var index = library.properties.named('index');
      expect(index.documentation, 'Line 1');
      expect(index.fileName, 'index-property.html');
    });

    // Check that doc comments can be recognized before a constant named
    // `index`. The documentation page of such a constant must not conflict
    // with the `index.html` page of the library.
    test('test_beforeConstantNamedIndex', () async {
      var library = await testBase.bootPackageWithLibrary('''
/// Line 1
const index = 0;
''');
      var index = library.constants.named('index');
      expect(index.documentation, 'Line 1');
      expect(index.fileName, 'index-constant.html');
    });

    // Check that doc comments can be recognized before a getter named `index`.
    // The documentation page of such a getter must not conflict with the
    // `index.html` page of the library.
    test('test_beforeGetterNamedIndex', () async {
      var library = await testBase.bootPackageWithLibrary('''
/// Line 1
int get index => 0;
''');
      var index = library.properties.named('index');
      expect(index.documentation, 'Line 1');
      expect(index.fileName, 'index-property.html');
    });

    // Check that doc comments can be recognized before a setter named `index`.
    // The documentation page of such a setter must not conflict with the
    // `index.html` page of the library.
    test('test_beforeSetterNamedIndex', () async {
      var library = await testBase.bootPackageWithLibrary('''
/// Line 1
void set index(int _) {}
''');
      var index = library.properties.named('index');
      expect(index.documentation, 'Line 1');
      expect(index.fileName, 'index-property.html');
    });
  });
}

// Copyright (c) 2024, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

import 'package:test/test.dart';

import 'dartdoc_test_base.dart';
import 'src/utils.dart';

void main() {
  group('TypeParameterTest', () {
    late DartdocTestBase testBase;

    setUp(() async {
      testBase = DartdocTestBase(libraryName: 'type_parameters');
      await testBase.setUp();
    });

    test('test_name', () async {
      var library = await testBase.bootPackageWithLibrary('''
void f<T>(int p) {}
''');
      var typeParameter = library.functions.named('f').typeParameters.first;
      expect(typeParameter.name, equals('T'));
      expect(typeParameter.fullyQualifiedName, equals('type_parameters.f.T'));
    });

    test('test_referenced', () async {
      var library = await testBase.bootPackageWithLibrary('''
/// Text [T].
void f<T>(int p) {}
typedef T = int;
''');
      var f = library.functions.named('f');
      // There is no link, but also no wrong link or crash.
      expect(f.documentationAsHtml, '<p>Text <code>T</code>.</p>');
    });

    test('test_referenced_wildcard', () async {
      var library = await testBase.bootPackageWithLibrary('''
/// Text [_].
void f<_>() {}
''');
      var f = library.functions.named('f');
      // There is no link, but also no wrong link or crash.
      expect(f.documentationAsHtml, '<p>Text <code>_</code>.</p>');
    });

    test('test_referenced_wildcardInParent', () async {
      var library = await testBase.bootPackageWithLibrary('''
class C<_> {
  /// Text [_].
  void m() {}
}
''');
      var m = library.classes.named('C').instanceMethods.named('m');
      // There is no link, but also no wrong link or crash.
      expect(m.documentationAsHtml, '<p>Text <code>_</code>.</p>');
    });
  });
}

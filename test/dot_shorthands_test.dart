// Copyright (c) 2025, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.
import 'package:test/test.dart';

import 'dartdoc_test_base.dart';
import 'src/utils.dart';

void main() {
  group('DotShorthandsTest', () {
    late DartdocTestBase testBase;

    setUp(() async {
      testBase = DartdocTestBase(libraryName: 'dot_shorthands');
      await testBase.setUp();
    });

    test('test_doc_dot_shorthand_property_access_success', () async {
      var library = await testBase.bootPackageWithLibrary('''
enum Color {
  red, green
}

class C {
  /// [Color] can be referenced but [.red] cannot.
  void m(Color p) {}

}
''');
      var m = library.classes.named('C').instanceMethods.named('m');

      expect(m.hasDocumentationComment, true);
      expect(
        m.documentationAsHtml,
        '<p><a href="${testBase.linkPrefix}/Color.html">Color</a> can be referenced but '
        '<code>.red</code> cannot.</p>',
      );
    });

    test('test_doc_dot_shorthand_constructor_invocation_success', () async {
      var library = await testBase.bootPackageWithLibrary('''
class C {
  /// Cannot link [.c()]
  void m(String p) {}

  C.c();
}
''');
      var m = library.classes.named('C').instanceMethods.named('m');

      expect(m.hasDocumentationComment, true);
      expect(
        m.documentationAsHtml,
        '<p>Cannot link <code>.c()</code></p>',
      );
    });

    test('test_doc_dot_shorthand_method_invocation_success', () async {
      var library = await testBase.bootPackageWithLibrary('''
class C {
  /// Cannot link [.f()]
  void m(String p) {}


  static C f() => C();
}
''');
      var m = library.classes.named('C').instanceMethods.named('m');

      expect(m.hasDocumentationComment, true);
      expect(
        m.documentationAsHtml,
        '<p>Cannot link <code>.f()</code></p>',
      );
    });

    test('test_doc_dot_shorthand_default_values_success', () async {
      // For now parameter default values are not linked so this test is just to
      // make sure we don't crash.
      var library = await testBase.bootPackageWithLibrary('''
enum Color {
  red, green
}

class C {
  void m({Color c = .red}) {}
}
''');
      var m = library.classes.named('C').instanceMethods.named('m');

      expect(m.hasDocumentationComment, false);
    });

    test('test_doc_dot_shorthand_annotation_success', () async {
      // For now parameters in annotations are not linked so this test is just to
      // make sure we don't crash.
      var library = await testBase.bootPackageWithLibrary('''
enum Color {
  red, green
}

class C {
  final Color c;
  const C(this.c);
}

@C(.red)
void m(){}
''');
      var m = library.functions.named('m');

      expect(m.hasAnnotations, true);
    });

    test('test_doc_dot_shorthand_const_init_success', () async {
      // Constant initializers are not linked so this test is just to make sure we
      // don't crash.
      var library = await testBase.bootPackageWithLibrary('''
enum Color {
  red, green
}
const Color favColor = .green;
''');
      var m = library.constants.named('favColor');

      expect(m.hasDocumentation, false);
    });
  });
}

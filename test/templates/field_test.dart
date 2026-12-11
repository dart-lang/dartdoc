// Copyright (c) 2022, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

import 'package:test/test.dart';

import '../src/utils.dart';
import 'template_test_base.dart';

void main() {
  group('FieldTest', () {
    late TemplateTestBase testBase;

    setUp(() async {
      testBase = TemplateTestBase(
        packageName: 'field_test',
        libraryName: 'field',
      );
      await testBase.setUp();
    });

    test('test_class_fieldName', () async {
      await testBase.createPackageWithLibrary('''
class C {
  int f1 = 1;
}
''');
      var f1Lines = testBase.readLines(['lib', 'C', 'f1.html']);
      f1Lines.expectMainContentContainsAllInOrder(
        [
          matches('<h1><span class="kind-property">f1</span> property'),
        ],
      );
    });

    test('test_class_annotations', () async {
      await testBase.createPackageWithLibrary('''
class C {
  @deprecated
  @A('message')
  int f1 = 1;
}

class A {
  const A(String m);
}
''');
      var f1Lines = testBase.readLines(['lib', 'C', 'f1.html']);
      f1Lines.expectMainContentContainsAllInOrder(
        [
          matches('<ol class="annotation-list">'),
          matches('<li>@deprecated</li>'),
          matches(
              r'<li>@<a href="../../lib/A/A.html">A</a>\(&#39;message&#39;\)</li>'),
          matches('</ol>'),
        ],
      );
    });

    test('test_class_docComment', () async {
      await testBase.createPackageWithLibrary('''
class C {
  /// Documentation text.
  int f1 = 1;
}
''');
      var f1Lines = testBase.readLines(['lib', 'C', 'f1.html']);
      f1Lines.expectMainContentContainsAllInOrder(
        [
          matches('<section class="desc markdown">'),
          matches('<p>Documentation text.</p>'),
        ],
      );
    });

    test('test_extension_fieldName', () async {
      await testBase.createPackageWithLibrary('''
extension E on String {
  int f1 = 1;
}
''');
      var f1Lines = testBase.readLines(['lib', 'E', 'f1.html']);
      f1Lines.expectMainContentContainsAllInOrder(
        [
          matches('<h1><span class="kind-property">f1</span> property'),
        ],
      );
    });

    test('test_extensionType_representationField_final', () async {
      await testBase.createPackageWithLibrary('''
extension type ET(
  /// Documentation text.
  int f1) {}
''');
      var f1Lines = testBase.readLines(['lib', 'ET', 'f1.html']);
      f1Lines.expectMainContentContainsAllInOrder(
        [
          matches(
              '<div class="features"><span class="feature">final</span></div>'),
        ],
      );
    });

    test('test_getter_signature', () async {
      await testBase.createPackageWithLibrary('''
class C {
  int get f1 => 1;
}
''');
      var f1Lines = testBase.readLines(['lib', 'C', 'f1.html']);
      f1Lines.expectMainContentContainsAllInOrder(
        [
          matches('<h1><span class="kind-property">f1</span> property'),
          matches('<section class="multi-line-signature">'),
          matches('<span class="returntype">int</span>'),
          matches('get'),
          matches('<span class="name ">f1</span>'),
        ],
      );
    });

    test('test_getter_overridingProperty_signature', () async {
      await testBase.createPackageWithLibrary('''
class C {
  int f1 = 0;
}
class D extends C {
  @override
  int get f1 => 1;
}
''');
      var f1Lines = testBase.readLines(['lib', 'D', 'f1.html']);
      f1Lines.expectMainContentContainsAllInOrder(
        [
          matches('<h1><span class="kind-property">f1</span> property'),
          matches('<section class="multi-line-signature">'),
          matches('<span class="returntype">int</span>'),
          matches('get'),
          matches('<span class="name ">f1</span>'),
        ],
      );
    });

    test('test_setter_signature', () async {
      await testBase.createPackageWithLibrary('''
class C {
  set f1(int value) {}
}
''');
      var f1Lines = testBase.readLines(['lib', 'C', 'f1.html']);
      f1Lines.expectMainContentContainsAllInOrder(
        [
          matches('<section class="multi-line-signature">'),
          matches('set'),
          matches('<span class="name ">f1</span>'),
          matches(r'<span class="signature">\('
              '<wbr><span class="parameter" id="f1=-param-value">'
              '<span class="type-annotation">int</span> '
              '<span class="parameter-name">value</span>'
              r'</span>\)'
              '</span>'),
        ],
      );
    });

    test('test_setter_overridingProperty_signature', () async {
      await testBase.createPackageWithLibrary('''
class C {
  int f1 = 0;
}
class D extends C {
  set f1(int value) {}
}
''');
      var f1Lines = testBase.readLines(['lib', 'D', 'f1.html']);
      f1Lines.expectMainContentContainsAllInOrder(
        [
          matches('<section class="multi-line-signature">'),
          matches('set'),
          matches('<span class="name ">f1</span>'),
          matches(r'<span class="signature">\('
              '<wbr><span class="parameter" id="f1=-param-value">'
              '<span class="type-annotation">int</span> '
              '<span class="parameter-name">value</span>'
              r'</span>\)'
              '</span>'),
        ],
      );
    });

    // TODO(srawlins): Add rendering tests:
    // * how inherited fields look on subclass page ('inherited' feature)
    // * static fields
    // * linked elements in signature
  });
}

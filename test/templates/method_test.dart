// Copyright (c) 2022, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

import 'package:test/test.dart';

import '../src/utils.dart';
import 'template_test_base.dart';

void main() {
  group('MethodTest', () {
    late TemplateTestBase testBase;

    setUp(() async {
      testBase =
          TemplateTestBase(packageName: 'method_test', libraryName: 'method');
      await testBase.setUp();
    });

    test('test_methodName', () async {
      await testBase.createPackageWithLibrary('''
class C {
  void m1() {}
}
''');
      var m1Lines = testBase.readLines(['lib', 'C', 'm1.html']);
      m1Lines.expectMainContentContainsAllInOrder([
        matches('<h1><span class="kind-method">m1</span> method'),
      ]);
    });

    test('test_annotations', () async {
      await testBase.createPackageWithLibrary('''
class A {
  const A(String m);
}

class C {
  @deprecated
  @A('message')
  void m1() {}
}
''');
      var m1Lines = testBase.readLines(['lib', 'C', 'm1.html']);
      m1Lines.expectMainContentContainsAllInOrder(
        [
          matches('<ol class="annotation-list">'),
          matches('<li>@deprecated</li>'),
          matches(
              r'<li>@<a href="../../lib/A/A.html">A</a>\(&#39;message&#39;\)</li>'),
          matches('</ol>'),
        ],
      );
    });

    test('test_onClass', () async {
      await testBase.createPackageWithLibrary('''
class C {
  void m1() {}
}
''');
      var m1Lines = testBase.readLines(['lib', 'C', 'm1.html']);
      m1Lines.expectMainContentContainsAllInOrder(
        [
          matches('<h1><span class="kind-method">m1</span> method'),
        ],
      );
    });

    test('test_onClass_static', () async {
      await testBase.createPackageWithLibrary('''
class C {
  static void m1() {}
}
''');
      var m1Lines = testBase.readLines(['lib', 'C', 'm1.html']);
      m1Lines.expectMainContentContainsAllInOrder(
        [
          matches('<h1><span class="kind-method">m1</span> static method'),
        ],
      );
    });

    test('test_onEnum', () async {
      await testBase.createPackageWithLibrary('''
enum E {
  one, two;
  void m1() {}
}
''');
      var m1Lines = testBase.readLines(['lib', 'E', 'm1.html']);
      m1Lines.expectMainContentContainsAllInOrder(
        [
          matches('<h1><span class="kind-method">m1</span> method'),
        ],
      );
    });

    test('test_onEnum_static', () async {
      await testBase.createPackageWithLibrary('''
enum E {
  one, two;
  static void m1() {}
}
''');
      var m1Lines = testBase.readLines(['lib', 'E', 'm1.html']);
      m1Lines.expectMainContentContainsAllInOrder(
        [
          matches('<h1><span class="kind-method">m1</span> static method'),
        ],
      );
    });

    test('test_onExtension', () async {
      await testBase.createPackageWithLibrary('''
extension E on int {
  void m1() {}
}
''');
      var m1Lines = testBase.readLines(['lib', 'E', 'm1.html']);
      m1Lines.expectMainContentContainsAllInOrder(
        [
          matches('<h1><span class="kind-method">m1</span> method'),
        ],
      );
    });

    test('test_onExtension_static', () async {
      await testBase.createPackageWithLibrary('''
extension E on int {
  static void m1() {}
}
''');
      var m1Lines = testBase.readLines(['lib', 'E', 'm1.html']);
      m1Lines.expectMainContentContainsAllInOrder(
        [
          matches('<h1><span class="kind-method">m1</span> static method'),
        ],
      );
    });

    test('test_onMixin', () async {
      await testBase.createPackageWithLibrary('''
mixin M {
  void m1() {}
}
''');
      var m1Lines = testBase.readLines(['lib', 'M', 'm1.html']);
      m1Lines.expectMainContentContainsAllInOrder(
        [
          matches('<h1><span class="kind-method">m1</span> method'),
        ],
      );
    });

    test('test_onMixin_static', () async {
      await testBase.createPackageWithLibrary('''
mixin M {
  static void m1() {}
}
''');
      var m1Lines = testBase.readLines(['lib', 'M', 'm1.html']);
      m1Lines.expectMainContentContainsAllInOrder(
        [
          matches('<h1><span class="kind-method">m1</span> static method'),
        ],
      );
    });

    test('test_onExtensionType', () async {
      await testBase.createPackageWithLibrary('''
extension type E(int it) {
  void m1() {}
}
''');
      var m1Lines = testBase.readLines(['lib', 'E', 'm1.html']);
      m1Lines.expectMainContentContainsAllInOrder(
        [
          matches('<h1><span class="kind-method">m1</span> method'),
        ],
      );
    });

    test('test_onExtensionType_static', () async {
      await testBase.createPackageWithLibrary('''
extension type E(int it) {
  static void m1() {}
}
''');
      var m1Lines = testBase.readLines(['lib', 'E', 'm1.html']);
      m1Lines.expectMainContentContainsAllInOrder(
        [
          matches('<h1><span class="kind-method">m1</span> static method'),
        ],
      );
    });

    // TODO(srawlins): Add rendering tests.
    // * how inherited members look on subclass page ('inherited' feature)
    // * generic methods
    // * linked elements in signature
  });
}

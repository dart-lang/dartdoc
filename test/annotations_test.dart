// Copyright (c) 2022, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

import 'package:dartdoc/src/model/model.dart';
import 'package:test/test.dart';

import 'dartdoc_test_base.dart';
import 'src/utils.dart';

void main() {
  group('AnnotationTest', () {
    late DartdocTestBase testBase;

    setUp(() async {
      testBase = DartdocTestBase(libraryName: 'annotations');
      await testBase.setUp();
    });

    test('test_deprecatedConstant', () async {
      var library = await testBase.bootPackageWithLibrary('''
@deprecated
int value = 0;
''');
      var valueVariable = library.properties.named('value');
      expect(valueVariable.hasAnnotations, true);
      var annotation = valueVariable.annotations.single;
      expect(
        annotation.linkedName,
        '<a href="${testBase.dartCoreUrlPrefix}/deprecated-constant.html">deprecated</a>',
      );
      expect(
        annotation.linkedNameWithParameters,
        '@<a href="${testBase.dartCoreUrlPrefix}/deprecated-constant.html">deprecated</a>',
      );
    });

    test('test_DeprecatedConstructorCall', () async {
      var library = await testBase.bootPackageWithLibrary('''
@Deprecated('text')
int value = 0;
''');
      var valueVariable = library.properties.named('value');
      expect(valueVariable.hasAnnotations, true);
      var annotation = valueVariable.annotations.single;
      expect(
        annotation.linkedName,
        '<a href="${testBase.dartCoreUrlPrefix}/Deprecated/Deprecated.html">Deprecated</a>',
      );
      expect(
        annotation.linkedNameWithParameters,
        '@<a href="${testBase.dartCoreUrlPrefix}/Deprecated/Deprecated.html">Deprecated</a>'
        '(&#39;text&#39;)',
      );
    });

    test('test_locallyDeclaredConstant', () async {
      var library = await testBase.bootPackageWithLibrary('''
class MyAnnotation {
  const MyAnnotation();
}

const myAnnotation = MyAnnotation();

@myAnnotation
int value = 0;
''');
      var valueVariable = library.properties.named('value');
      expect(valueVariable.hasAnnotations, true);
      var annotation = valueVariable.annotations.single;
      expect(
        annotation.linkedName,
        '<a href="${htmlBasePlaceholder}annotations/myAnnotation-constant.html">'
        'myAnnotation</a>',
      );
      expect(
        annotation.linkedNameWithParameters,
        '@<a href="${htmlBasePlaceholder}annotations/myAnnotation-constant.html">'
        'myAnnotation</a>',
      );
    });

    test('test_locallyDeclaredConstant_private', () async {
      var library = await testBase.bootPackageWithLibrary('''
class MyAnnotation {
  const MyAnnotation();
}

const _myAnnotation = MyAnnotation();

@_myAnnotation
int value = 0;
''');
      var valueVariable = library.properties.named('value');
      expect(valueVariable.hasAnnotations, false);
    });

    test('test_locallyDeclaredStaticConstant', () async {
      var library = await testBase.bootPackageWithLibrary('''
class MyAnnotation {
  const MyAnnotation();
}

class C {
  static const myAnnotation = MyAnnotation();
}

@C.myAnnotation
int value = 0;
''');
      var valueVariable = library.properties.named('value');
      expect(valueVariable.hasAnnotations, true);
      var annotation = valueVariable.annotations.single;
      expect(
        annotation.linkedName,
        '<a href="${htmlBasePlaceholder}annotations/C/myAnnotation-constant.html">'
        'myAnnotation</a>',
      );
      expect(
        annotation.linkedNameWithParameters,
        '@<a href="${htmlBasePlaceholder}annotations/C/myAnnotation-constant.html">'
        'myAnnotation</a>',
      );
    });

    test('test_locallyDeclaredStaticConstant_private', () async {
      var library = await testBase.bootPackageWithLibrary('''
class MyAnnotation {
  const MyAnnotation();
}

class C {
  static const _myAnnotation = MyAnnotation();
}

@C._myAnnotation
int value = 0;
''');
      var valueVariable = library.properties.named('value');
      expect(valueVariable.hasAnnotations, false);
    });

    test('test_locallyDeclaredStaticConstant_privateClass', () async {
      var library = await testBase.bootPackageWithLibrary('''
class MyAnnotation {
  const MyAnnotation();
}

class _C {
  static const myAnnotation = MyAnnotation();
}

@_C.myAnnotation
int value = 0;
''');
      var valueVariable = library.properties.named('value');
      expect(valueVariable.hasAnnotations, false);
    });

    test('test_locallyDeclaredConstructorCall', () async {
      var library = await testBase.bootPackageWithLibrary('''
class MyAnnotation {
  const MyAnnotation(bool b);
}

@MyAnnotation(true)
int value = 0;
''');
      var valueVariable = library.properties.named('value');
      expect(valueVariable.hasAnnotations, true);
      var annotation = valueVariable.annotations.single;
      expect(
        annotation.linkedName,
        '<a href="${htmlBasePlaceholder}annotations/MyAnnotation/MyAnnotation.html">'
        'MyAnnotation</a>',
      );
      expect(
        annotation.linkedNameWithParameters,
        '@<a href="${htmlBasePlaceholder}annotations/MyAnnotation/MyAnnotation.html">'
        'MyAnnotation</a>(true)',
      );
    });

    test('test_locallyDeclaredConstructorCall_private', () async {
      var library = await testBase.bootPackageWithLibrary('''
class _MyAnnotation {
  const _MyAnnotation(bool b);
}

@_MyAnnotation(true)
int value = 0;
''');
      var valueVariable = library.properties.named('value');
      expect(valueVariable.hasAnnotations, false);
    });

    test('test_locallyDeclaredConstructorCall_named', () async {
      var library = await testBase.bootPackageWithLibrary('''
class MyAnnotation {
  const MyAnnotation.named(bool b);
}

@MyAnnotation.named(true)
int value = 0;
''');
      var valueVariable = library.properties.named('value');
      expect(valueVariable.hasAnnotations, true);
      var annotation = valueVariable.annotations.single;
      expect(
        annotation.linkedName,
        '<a href="${htmlBasePlaceholder}annotations/MyAnnotation/MyAnnotation.named.html">'
        'MyAnnotation.named</a>',
      );
      expect(
        annotation.linkedNameWithParameters,
        '@<a href="${htmlBasePlaceholder}annotations/MyAnnotation/MyAnnotation.named.html">'
        'MyAnnotation.named</a>(true)',
      );
    });

    test('test_locallyDeclaredConstructorCall_named_private', () async {
      var library = await testBase.bootPackageWithLibrary('''
class MyAnnotation {
  const MyAnnotation._named(bool b);
}

@MyAnnotation._named(true)
int value = 0;
''');
      var valueVariable = library.properties.named('value');
      expect(valueVariable.hasAnnotations, false);
    });

    test('test_genericConstructorCall', () async {
      var library = await testBase.bootPackageWithLibrary('''
class Ann<T> {
  final T f;
  const Ann(this.f);
}

@Ann(true)
int value = 0;
''');
      var valueVariable = library.properties.named('value');
      expect(valueVariable.hasAnnotations, true);
      var annotation = valueVariable.annotations.single;
      expect(
        annotation.linkedName,
        '<a href="${htmlBasePlaceholder}annotations/Ann/Ann.html">Ann</a>',
      );
      expect(
        annotation.linkedNameWithParameters,
        '@<a href="${htmlBasePlaceholder}annotations/Ann/Ann.html">Ann</a>'
        '&lt;<a href="${testBase.dartCoreUrlPrefix}/bool-class.html">bool</a>&gt;'
        '(true)',
      );
    });
  });
}

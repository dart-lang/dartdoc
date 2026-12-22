// Copyright (c) 2022, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

import 'package:analyzer/file_system/memory_file_system.dart';
import 'package:dartdoc/src/model/model.dart';
import 'package:test/test.dart';

import 'src/test_descriptor_utils.dart' as d;
import 'src/utils.dart';

void main() async {
  const libraryName = 'element_types';
  const placeholder = '%%__HTMLBASE_dartdoc_internal__%%';
  const linkPrefix = '$placeholder$libraryName';

  final intLink =
      '<a href="$sdkDocsUrlPrefix/dart-core/int-class.html">int</a>';
  final stringLink =
      '<a href="$sdkDocsUrlPrefix/dart-core/String-class.html">String</a>';

  final packageMetaProvider = testPackageMetaProvider;
  final resourceProvider =
      packageMetaProvider.resourceProvider as MemoryResourceProvider;
  late String packagePath;

  Future<void> setUpPackage(String name) async {
    packagePath = await d.createPackage(
      name,
      resourceProvider: resourceProvider,
    );
  }

  Future<Library> bootPackageWithLibrary(String libraryContent) async {
    await d
        .dir('lib', [
          d.file('lib.dart', '''
library $libraryName;

$libraryContent
'''),
        ])
        .createInMemory(resourceProvider, packagePath);

    final packageGraph = await bootBasicPackage(
      packagePath,
      packageMetaProvider,
    );
    return packageGraph.libraries.named(libraryName);
  }

  await setUpPackage(libraryName);

  group('interface type', () {
    test('simple class has rendered names', () async {
      final library = await bootPackageWithLibrary('''
class C {}
void f(C p) {}
''');
      final fFunction = library.functions.named('f');
      final parameterType = fFunction.parameters.single.modelType;

      expect(
        parameterType.linkedName,
        equals('<a href="$linkPrefix/C-class.html">C</a>'),
      );
      expect(parameterType.nameWithGenerics, equals('C'));
    });

    test('simple nullable class has rendered names', () async {
      final library = await bootPackageWithLibrary('''
class C {}
void f(C? p) {}
''');
      final fFunction = library.functions.named('f');
      final parameterType = fFunction.parameters.single.modelType;

      expect(
        parameterType.linkedName,
        equals('<a href="$linkPrefix/C-class.html">C</a>?'),
      );
      expect(parameterType.nameWithGenerics, equals('C?'));
    });

    test(
      'generic class, instantiated with a simple type, has rendered names',
      () async {
        final library = await bootPackageWithLibrary('''
class C<T> {}
void f(C<int> p) {}
''');
        final fFunction = library.functions.named('f');
        final parameterType = fFunction.parameters.single.modelType;

        expect(
          parameterType.linkedName,
          '<a href="$linkPrefix/C-class.html">C</a>'
          '<span class="signature">&lt;<wbr>'
          '<span class="type-parameter">$intLink</span>&gt;</span>',
        );
        expect(
          parameterType.nameWithGenerics,
          equals('C&lt;<wbr><span class="type-parameter">int</span>&gt;'),
        );
      },
    );

    test(
      'generic class, instantiated with a simple nullable type, has a linked '
      'name',
      () async {
        final library = await bootPackageWithLibrary('''
class C<T> {}
void f(C<int?> p) {}
''');
        final fFunction = library.functions.named('f');
        final parameterType = fFunction.parameters.single.modelType;

        expect(
          parameterType.linkedName,
          '<a href="$linkPrefix/C-class.html">C</a>'
          '<span class="signature">&lt;<wbr>'
          '<span class="type-parameter">$intLink?</span>&gt;</span>',
        );
      },
    );

    test(
      'generic class, instantiated with a type variable, has a linked name',
      () async {
        final library = await bootPackageWithLibrary('''
class C<T> {}
void f<T>(C<T> p) {}
''');
        final fFunction = library.functions.named('f');
        final parameterType = fFunction.parameters.single.modelType;

        expect(
          parameterType.linkedName,
          '<a href="$linkPrefix/C-class.html">C</a>'
          '<span class="signature">&lt;<wbr>'
          '<span class="type-parameter">T</span>&gt;</span>',
        );
      },
    );
  });

  group('function type', () {
    test('simple function type has rendered names', () async {
      final library = await bootPackageWithLibrary('''
void f(int Function(String) p) {}
''');
      final fFunction = library.functions.named('f');
      final parameterType = fFunction.parameters.single.modelType;

      expect(
        parameterType.linkedName,
        '$intLink Function'
        '<span class="signature">'
        '(<span class="parameter" id="param-">'
        '<span class="type-annotation">$stringLink</span>'
        '</span>)</span>',
      );
      expect(parameterType.nameWithGenerics, equals('Function'));
    });

    test('nullable function type has rendered names', () async {
      final library = await bootPackageWithLibrary('''
void f(int Function(String)? p) {}
''');
      final fFunction = library.functions.named('f');
      final parameterType = fFunction.parameters.single.modelType;

      expect(
        parameterType.linkedName,
        '$intLink Function'
        '<span class="signature">'
        '(<span class="parameter" id="param-">'
        '<span class="type-annotation">$stringLink</span>'
        '</span>)</span>?',
      );
      expect(parameterType.nameWithGenerics, equals('Function'));
    });

    test('generic function type has rendered names', () async {
      final library = await bootPackageWithLibrary('''
void f(int Function<T>(T)? p) {}
''');
      final fFunction = library.functions.named('f');
      final parameterType = fFunction.parameters.single.modelType;

      expect(
        parameterType.linkedName,
        '$intLink Function'
        '&lt;<wbr><span class="type-parameter">T</span>&gt;'
        '<span class="signature">'
        '(<span class="parameter" id="param-">'
        '<span class="type-annotation">T</span></span>)</span>?',
      );
      expect(
        parameterType.nameWithGenerics,
        'Function&lt;<wbr><span class="type-parameter">T</span>&gt;',
      );
    });
  });

  group('other types', () {
    test('"dynamic" type has rendered names', () async {
      final library = await bootPackageWithLibrary('''
void f(dynamic p) {}
''');
      final fFunction = library.functions.named('f');
      final parameterType = fFunction.parameters.single.modelType;

      expect(parameterType.linkedName, equals('dynamic'));
      expect(parameterType.nameWithGenerics, equals('dynamic'));
    });

    test('"Never" type has rendered names', () async {
      final library = await bootPackageWithLibrary('''
void f(Never p) {}
''');
      final fFunction = library.functions.named('f');
      final parameterType = fFunction.parameters.single.modelType;

      expect(parameterType.linkedName, equals('Never'));
      expect(parameterType.nameWithGenerics, equals('Never'));
    });

    test('"void" type has rendered names', () async {
      final library = await bootPackageWithLibrary('''
void f(void p) {}
''');
      final fFunction = library.functions.named('f');
      final parameterType = fFunction.parameters.single.modelType;

      expect(parameterType.linkedName, equals('void'));
      expect(parameterType.nameWithGenerics, equals('void'));
    });
  });

  group('equal types from different declarations', () {
    test('keep their own type alias in a type argument', () async {
      final library = await bootPackageWithLibrary('''
typedef Millis = int;
List<Millis> f() => [];
List<int> g() => [];
''');

      expect(
        library.functions.named('f').modelType.returnType.nameWithGenericsPlain,
        equals('List<Millis>'),
      );
      expect(
        library.functions.named('g').modelType.returnType.nameWithGenericsPlain,
        equals('List<int>'),
      );
    });

    test('keep their own type alias in a record field', () async {
      final library = await bootPackageWithLibrary('''
typedef Millis = int;
(Millis,) f() => (0,);
(int,) g() => (0,);
''');

      expect(
        library.functions.named('f').modelType.returnType.linkedName,
        contains('>Millis</a>'),
      );
      expect(
        library.functions.named('g').modelType.returnType.linkedName,
        allOf(contains(intLink), isNot(contains('Millis'))),
      );
    });

    test('keep their own type parameter name', () async {
      final library = await bootPackageWithLibrary('''
List<A> f<A>(A p) => [];
List<B> g<B>(B p) => [];
''');

      expect(
        library.functions.named('f').modelType.returnType.nameWithGenericsPlain,
        equals('List<A>'),
      );
      expect(
        library.functions.named('g').modelType.returnType.nameWithGenericsPlain,
        equals('List<B>'),
      );
    });

    test('keep their own function type parameter name', () async {
      final library = await bootPackageWithLibrary('''
void f(void Function(int width) p) {}
void g(void Function(int height) p) {}
''');

      expect(
        library.functions.named('f').parameters.single.modelType.linkedName,
        contains('<span class="parameter-name">width</span>'),
      );
      expect(
        library.functions.named('g').parameters.single.modelType.linkedName,
        contains('<span class="parameter-name">height</span>'),
      );
    });
  });
}

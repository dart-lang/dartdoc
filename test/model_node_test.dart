// Copyright (c) 2022, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

import 'package:dartdoc/src/model/model_node.dart';
import 'package:test/test.dart';

import 'dartdoc_test_base.dart';
import 'src/utils.dart';

void main() {
  group('ModelNodeTest', () {
    late DartdocTestBase testBase;

    setUp(() async {
      testBase = DartdocTestBase(libraryName: 'model_node');
      await testBase.setUp();
    });

    test('test_onClass_refersToDartCoreImportedElement', () async {
      var library = await testBase.bootPackageWithLibrary('''
/// Refers to [int].
class C {}
''');
      var c = library.classes.named('C');
      expect(c.name, equals('C'));
      var commentReferenceData = c.modelNode!.commentData!.references;
      expect(
        commentReferenceData['int'],
        isA<CommentReferenceData>()
            .having((e) => e.name, 'name', 'int')
            .having((e) => e.offset, 'offset', testBase.realOffsetFor(15))
            .having((e) => e.length, 'length', 3),
      );
    });

    test('test_onClass_refersToDocImportedElement', () async {
      const preamble = "/// @docImport 'dart:async';";
      var library = await testBase.bootPackageWithLibrary('''
/// Refers to [FutureOr].
class C {}
''', libraryPreamble: preamble);
      var c = library.classes.named('C');
      expect(c.name, equals('C'));
      var commentReferenceData = c.modelNode!.commentData!.references;
      expect(
        commentReferenceData['FutureOr'],
        isA<CommentReferenceData>()
            .having((e) => e.name, 'name', 'FutureOr')
            .having(
              (e) => e.offset,
              'offset',
              testBase.realOffsetFor(15) + preamble.length,
            )
            .having((e) => e.length, 'length', 8),
      );
    });

    test('test_onClass_refersToImportedElement_propertyAccess', () async {
      var library = await testBase.bootPackageWithLibrary('''
import 'dart:async' as async;
/// Refers to [async.Future.value].
class C {}
''');
      var c = library.classes.named('C');
      expect(c.name, equals('C'));
      var commentReferenceData = c.modelNode!.commentData!.references;
      expect(
        commentReferenceData['async.Future.value'],
        isA<CommentReferenceData>()
            .having((e) => e.name, 'name', 'async.Future.value')
            .having((e) => e.offset, 'offset', testBase.realOffsetFor(45))
            .having((e) => e.length, 'length', 18),
      );
    });

    test('test_onClass_refersToImportedElement_prefixedIdentifier', () async {
      var library = await testBase.bootPackageWithLibrary('''
/// Refers to [Future.value].
class C {}
''');
      var c = library.classes.named('C');
      expect(c.name, equals('C'));
      var commentReferenceData = c.modelNode!.commentData!.references;
      expect(
        commentReferenceData['Future.value'],
        isA<CommentReferenceData>()
            .having((e) => e.name, 'name', 'Future.value')
            .having((e) => e.offset, 'offset', testBase.realOffsetFor(15))
            .having((e) => e.length, 'length', 12),
      );
    });

    test('test_onInstanceGetter_refersToDartCoreImportedElement', () async {
      var library = await testBase.bootPackageWithLibrary('''
class C {
  /// Refers to [int].
  int get g => 1;
}
''');
      var g = library.classes.named('C').instanceAccessors.named('g');
      expect(g.name, equals('g'));
      var commentReferenceData = g.modelNode!.commentData!.references;
      expect(
        commentReferenceData['int'],
        isA<CommentReferenceData>()
            .having((e) => e.name, 'name', 'int')
            .having((e) => e.offset, 'offset', testBase.realOffsetFor(27))
            .having((e) => e.length, 'length', 3),
      );
    });

    test('test_onVariableDeclarationList', () async {
      var library = await testBase.bootPackageWithLibrary('''
/// Refers to [int].
int a = 1, b = 2;
''');
      var a = library.properties.named('a');
      expect(a.name, equals('a'));
      var aData = a.modelNode!.commentData!.references;
      expect(
        aData['int'],
        isA<CommentReferenceData>()
            .having((e) => e.name, 'name', 'int')
            .having((e) => e.offset, 'offset', testBase.realOffsetFor(15))
            .having((e) => e.length, 'length', 3),
      );

      var b = library.properties.named('b');
      expect(b.name, equals('b'));
      var bData = b.modelNode!.commentData!.references;
      expect(
        bData['int'],
        isA<CommentReferenceData>()
            .having((e) => e.name, 'name', 'int')
            .having((e) => e.offset, 'offset', testBase.realOffsetFor(15))
            .having((e) => e.length, 'length', 3),
      );
    });

    test('test_stripIndent_noIndent', () {
      expect(
        'void foo() {\n  print(1);\n}\n'.stripIndent,
        'void foo() {\n  print(1);\n}\n',
      );
    });

    test('test_stripIndent_sameIndent', () {
      expect(
        '  void foo() {\n    print(1);\n  }\n'.stripIndent,
        'void foo() {\n  print(1);\n}\n',
      );
    });

    test('test_stripIndent_oddIndent', () {
      expect(
        '   void foo() {\n     print(1);\n   }\n'.stripIndent,
        'void foo() {\n  print(1);\n}\n',
      );
    });

    test('test_stripDocComments_noComments', () {
      expect(
        'void foo() {\n  print(1);\n}\n'.stripDocComments,
        'void foo() {\n  print(1);\n}\n',
      );
    });

    test('test_stripDocComments_lineComments', () {
      expect(
        '/// foo comment\nvoid foo() {\n  print(1);\n}\n'.stripDocComments,
        'void foo() {\n  print(1);\n}\n',
      );
    });

    test('test_stripDocComments_blockComments1', () {
      expect(
        '/** foo comment */\nvoid foo() {\n  print(1);\n}\n'.stripDocComments,
        'void foo() {\n  print(1);\n}\n',
      );
    });

    test('test_stripDocComments_blockComments2', () {
      expect(
        '/**\n * foo comment\n */\nvoid foo() {\n  print(1);\n}\n'
            .stripDocComments,
        'void foo() {\n  print(1);\n}\n',
      );
    });
  });
}

// Copyright (c) 2022, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

import 'package:test/test.dart';

import 'dartdoc_test_base.dart';
import 'src/test_descriptor_utils.dart' as d;
import 'src/utils.dart';

void main() {
  group('MultiplyDefinedTest', () {
    late DartdocTestBase testBase;

    setUp(() async {
      testBase = DartdocTestBase(libraryName: 'multiply_defined');
      await testBase.setUp();
    });

    test('test_referencingAnErroneousMultiplyDefinedElement', () async {
      await d
          .dir('lib', [
            d.file('import1.dart', 'class C {}'),
            d.file('import2.dart', 'class C {}'),
            d.file('lib.dart', '''
library ${testBase.libraryName};

import 'import1.dart';
import 'import2.dart';

/// Reference to [C].
void foo(C c) {}
'''),
          ])
          .createInMemory(testBase.resourceProvider, testBase.packagePath);

      var packageGraph = await bootBasicPackage(
        testBase.packagePath,
        testBase.packageMetaProvider,
      );
      var library = packageGraph.libraries.named(testBase.libraryName);
      var fooFunction = library.functions.named('foo');
      expect(
        fooFunction.documentationAsHtml,
        '<p>Reference to <a href="${testBase.placeholder}import1/C-class.html">C</a>.</p>',
      );
    });
  });
}

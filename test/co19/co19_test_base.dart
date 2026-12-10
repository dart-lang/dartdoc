// Copyright (c) 2025, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

import 'package:dartdoc/src/model/library.dart';
import 'package:test/test.dart';

import '../documentation_comment_test_base.dart';
import '../src/test_descriptor_utils.dart' as d;
import '../src/utils.dart';

class Co19TestBase extends DocumentationCommentTestBase {
  Co19TestBase({
    super.libraryName = 'co19',
    super.packageName = 'co19',
    super.sdkConstraint,
    super.pubDependencyPaths,
    super.experiments,
    super.skipUnreachableSdkLibraries,
  });

  void expectDocComment(dynamic matcher) {
    expect(libraryModel.documentation, matcher);
  }

  /// Boots a package with the single library file `lib/co19.dart` whose
  /// content is exactly [content].
  Future<Library> bootLibrary(String content) async =>
      (await bootPackageFromFiles([d.file('lib/co19.dart', content)]))
          .libraries
          .named(libraryName);
}

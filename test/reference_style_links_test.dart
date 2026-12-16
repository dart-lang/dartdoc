// Copyright (c) 2026, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

import 'package:test/test.dart';

import 'dartdoc_test_base.dart';
import 'src/utils.dart';

void main() {
  group('ReferenceStyleLinksTest', () {
    late DartdocTestBase testBase;

    setUp(() async {
      testBase = DartdocTestBase(libraryName: 'reference_style_links');
      await testBase.setUp();
    });

    test(
      'test_referenceStyleLink_withDefinedReference_usesMarkdownLink',
      () async {
        var library = await testBase.bootPackageWithLibrary('''
class C {
  /// The [*banana*][Bananas] is fine.
  ///
  /// [Bananas]: http://example.com/bananas "example of bananas"
  void m() {}
}
''');

        var m = library.classes.named('C').instanceMethods.named('m');

        expect(
          m.documentationAsHtml,
          '<p>The <a href="http://example.com/bananas" '
          'title="example of bananas"><em>banana</em></a> is fine.</p>',
        );
      },
    );

    test(
      'test_referenceStyleLink_withoutDefinition_fallsBackToDocLink',
      () async {
        var library = await testBase.bootPackageWithLibrary('''
class Foo {
  static int get bar => 0;
}

class C {
  /// Link [Foo.current.bar][Foo.bar].
  void m() {}
}
''');

        var m = library.classes.named('C').instanceMethods.named('m');

        expect(
          m.documentationAsHtml,
          '<p>Link <a href="${testBase.linkPrefix}/Foo/bar.html">'
          'Foo.current.bar</a>.</p>',
        );
      },
    );

    test(
      'test_referenceStyleLink_withoutDefinition_preservesFirstLabel',
      () async {
        var library = await testBase.bootPackageWithLibrary('''
class Platform {
  static Platform get current => Platform();
  String get nativePlatform => 'linux';
}

class C {
  /// [Platform.current][Platform.nativePlatform]
  void m() {}
}
''');

        var m = library.classes.named('C').instanceMethods.named('m');

        expect(
          m.documentationAsHtml,
          '<p><a href="${testBase.linkPrefix}/Platform/nativePlatform.html">'
          'Platform.current</a></p>',
        );
      },
    );

    test(
      'test_referenceStyleLink_withoutDefinition_preservesInlineCode',
      () async {
        var library = await testBase.bootPackageWithLibrary('''
class Platform {
  static Platform get current => Platform();
  String get nativePlatform => 'linux';
}

class C {
  /// [`Platform.current.nativePlatform`][Platform.nativePlatform]
  void m() {}
}
''');

        var m = library.classes.named('C').instanceMethods.named('m');

        expect(
          m.documentationAsHtml,
          '<p><a href="${testBase.linkPrefix}/Platform/nativePlatform.html">'
          '<code>Platform.current.nativePlatform</code></a></p>',
        );
      },
    );

    test(
      'full, shortcut, and collapsed references to the same target',
      () async {
        var library = await testBase.bootPackageWithLibrary('''
class Foo {
  static int get bar => 0;
}

/// [see *bar*][Foo.bar], [Foo.bar], [Foo.bar][].
class C {}
''');
        var href = '${testBase.linkPrefix}/Foo/bar.html';
        expect(
          library.classes.named('C').documentationAsHtml,
          '<p><a href="$href">see <em>bar</em></a>, '
          '<a href="$href">Foo.bar</a>, <a href="$href">Foo.bar</a>.</p>',
        );
      },
    );

    test('full reference with escaped brackets in the target', () async {
      var library = await testBase.bootPackageWithLibrary(r'''
/// [`map[key]`][Map.\[\]]
class C {}
''');
      expect(
        library.classes.named('C').documentationAsHtml,
        '<p><a href="${testBase.dartCoreUrlPrefix}/Map/operator_get.html">'
        '<code>map[key]</code></a></p>',
      );
    });

    test('unresolved reference with an inline-code label', () async {
      var library = await testBase.bootPackageWithLibrary('''
/// [`shown`][Missing]
class C {}
''');
      expect(
        library.classes.named('C').documentationAsHtml,
        '<p><code>shown</code></p>',
      );
    });

    test(
      'unresolved full references preserve mixed and plain labels',
      () async {
        var library = await testBase.bootPackageWithLibrary('''
/// [see `shown`][Missing], [see *this*][Missing], [some text][Missing],
/// [Missing][Missing], [Missing][].
class C {}
''');
        expect(
          library.classes.named('C').documentationAsHtml,
          '<p>see <code>shown</code>, see <em>this</em>, some text,\n'
          'Missing, <code>Missing</code>.</p>',
        );
      },
    );
  });
}

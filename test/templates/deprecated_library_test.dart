// Copyright (c) 2026, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

import 'package:test/test.dart';

import 'template_test_base.dart';

void main() {
  group('DeprecatedLibraryTest', () {
    late TemplateTestBase testBase;

    setUp(() async {
      testBase = TemplateTestBase(
        packageName: 'deprecated_library_test',
        libraryName: 'deprecated_lib',
      );
      await testBase.setUp();
    });

    test(
      'deprecated library and member pages have banner and metadata',
      () async {
        await testBase.createPackageWithLibrary('''
@Deprecated(
  'Use package:web instead. See https://dart.dev/go/package-web.',
)
library;

class C {
  C();
  int p = 0;
  void m() {}
}

enum E { a }
mixin M {}
extension Ext on C {}
extension type ET(int value) {}
void f() {}
typedef T = void Function();
final int v = 1;
''');

        var libraryHtml = testBase.readLines(['lib', 'index.html']).join('\n');
        expect(
          libraryHtml,
          contains('<title>lib library (deprecated) - Dart API</title>'),
        );
        expect(
          libraryHtml,
          contains(
            '<meta name="description" content="Deprecated. Use package:web '
            'instead. See https:&#47;&#47;dart.dev&#47;go&#47;package-web. '
            'lib library API docs',
          ),
        );
        expect(
          libraryHtml,
          contains('<div class="markdown-alert markdown-alert-warning">'),
        );
        expect(
          libraryHtml,
          contains('<p class="markdown-alert-title">Deprecated</p>'),
        );
        expect(
          libraryHtml,
          contains(
            '<p>This library is deprecated. Use package:web instead. See '
            '<a href="https://dart.dev/go/package-web">'
            'https://dart.dev/go/package-web</a>.</p>',
          ),
        );

        for (var pathParts in [
          ['lib', 'C-class.html'],
          ['lib', 'C', 'C.html'],
          ['lib', 'C', 'm.html'],
          ['lib', 'C', 'p.html'],
          ['lib', 'E.html'],
          ['lib', 'M-mixin.html'],
          ['lib', 'Ext.html'],
          ['lib', 'ET-extension-type.html'],
          ['lib', 'f.html'],
          ['lib', 'T.html'],
          ['lib', 'v.html'],
        ]) {
          var html = testBase.readLines(pathParts).join('\n');
          expect(
            html,
            contains('(deprecated) - '),
            reason: pathParts.join('/'),
          );
          expect(
            html,
            contains(
              '<meta name="description" content="Deprecated. Use package:web '
              'instead. See https:&#47;&#47;dart.dev&#47;go&#47;package-web. ',
            ),
            reason: pathParts.join('/'),
          );
          expect(
            html,
            contains('<div class="markdown-alert markdown-alert-warning">'),
            reason: pathParts.join('/'),
          );
          expect(
            html,
            contains('<p class="markdown-alert-title">Deprecated</p>'),
            reason: pathParts.join('/'),
          );
          expect(
            html,
            contains(
              'Use package:web instead. See '
              '<a href="https://dart.dev/go/package-web">'
              'https://dart.dev/go/package-web</a>.',
            ),
            reason: pathParts.join('/'),
          );
        }
      },
    );

    test(
      'bare @deprecated omits next release and avoids strike-through link',
      () async {
        await testBase.createPackageWithLibrary('''
@deprecated
library;

class C {}
''');

        var libraryHtml = testBase.readLines(['lib', 'index.html']).join('\n');
        expect(libraryHtml, contains('<p>This library is deprecated.</p>'));
        expect(libraryHtml, isNot(contains('next release')));

        var classHtml = testBase.readLines(['lib', 'C-class.html']).join('\n');
        expect(
          classHtml,
          contains('<div class="markdown-alert markdown-alert-warning">'),
        );
        expect(
          classHtml,
          contains('The <a href="../lib/">lib</a> library is deprecated.</p>'),
        );
        expect(
          classHtml,
          isNot(contains('<a class="deprecated" href="../lib/">')),
        );
        expect(classHtml, isNot(contains('next release')));
        expect(
          classHtml,
          contains(
            '<meta name="description" content="Deprecated. API docs for the C '
            'class from the lib library',
          ),
        );
      },
    );

    test('escapes HTML and linkifies URLs with query parameters', () async {
      await testBase.createPackageWithLibrary('''
@Deprecated('Use <Foo> & "bar". See https://example.com/?a=1&b=2.')
library;

class C {}
''');

      var classHtml = testBase.readLines(['lib', 'C-class.html']).join('\n');
      expect(
        classHtml,
        contains(
          'Use &lt;Foo&gt; &amp; &quot;bar&quot;. See '
          '<a href="https://example.com/?a=1&amp;b=2">'
          'https://example.com/?a=1&amp;b=2</a>.',
        ),
      );
    });

    test('non-deprecated library has no banner or deprecated metadata', () async {
      await testBase.createPackageWithLibrary('''
library;

class C {
  int operator -(int other) => other;
}
''');

      var libraryHtml = testBase.readLines(['lib', 'index.html']).join('\n');
      expect(libraryHtml, isNot(contains('markdown-alert-warning')));

      var classHtml = testBase.readLines(['lib', 'C-class.html']).join('\n');
      expect(classHtml, isNot(contains('markdown-alert-warning')));
      expect(classHtml, isNot(contains('(deprecated)')));
      expect(classHtml, isNot(contains('content="Deprecated.')));

      var opHtml = testBase
          .readLines(['lib', 'C', 'operator_minus.html'])
          .join('\n');
      expect(
        opHtml,
        contains(
          '<title>operator - method - C class - lib library - Dart API</title>',
        ),
      );
    });

    test(
      'deprecated class in active library has metadata without library banner',
      () async {
        await testBase.createPackageWithLibrary('''
library;

@Deprecated('Use D instead.')
class C {}
''');

        var classHtml = testBase.readLines(['lib', 'C-class.html']).join('\n');
        expect(classHtml, isNot(contains('markdown-alert-warning')));
        expect(
          classHtml,
          contains(
            '<title>C class (deprecated) - lib library - Dart API</title>',
          ),
        );
        expect(
          classHtml,
          contains(
            '<meta name="description" content="Deprecated. Use D instead. '
            'API docs for the C class',
          ),
        );
      },
    );

    test('deprecated meta description appends period when missing', () async {
      await testBase.createPackageWithLibrary('''
library;

@Deprecated('Use D instead')
class C {}
''');

      var classHtml = testBase.readLines(['lib', 'C-class.html']).join('\n');
      expect(
        classHtml,
        contains(
          '<meta name="description" content="Deprecated. Use D instead. '
          'API docs for the C class',
        ),
      );
    });

    test('deprecated operator - builds exact title without splitting operator name', () async {
      await testBase.createPackageWithLibrary('''
@Deprecated('Use something else.')
library;

class C {
  int operator -(int other) => other;
}
''');

      var opHtml = testBase
          .readLines(['lib', 'C', 'operator_minus.html'])
          .join('\n');
      expect(
        opHtml,
        contains(
          '<title>operator - method (deprecated) - C class - lib library - Dart API</title>',
        ),
      );
    });
  });
}

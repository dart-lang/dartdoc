// Copyright (c) 2026, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

import 'package:dartdoc/src/warnings.dart';
import 'package:test/test.dart';

import 'documentation_comment_test_base.dart';
import 'src/utils.dart' as utils;

void main() {
  group('ExampleDirectiveTest', () {
    late _ExampleDirectiveTest testBase;

    setUp(() async {
      testBase = _ExampleDirectiveTest();
      await testBase.setUp();
    });

    test('test_processesExampleDirective', () async {
      await testBase._bootPackage(
        '''
/// Text.
///
/// {@example /examples/hello.dart}
///
/// End text.
''',
        files: {'examples/hello.dart': 'void main() => print("hello");'},
      );

      var doc = await testBase.libraryModel.processComment();

      testBase.expectNoWarnings();
      expect(
        doc,
        equals('''
Text.

```dart
void main() => print("hello");
```

End text.'''),
      );
    });

    test('test_processesExampleDirective_noExtension_noLang', () async {
      await testBase._bootPackage(
        '''
/// {@example /examples/hello}
''',
        files: {'examples/hello': 'hello world'},
      );

      var doc = await testBase.libraryModel.processComment();

      testBase.expectNoWarnings();
      expect(
        doc,
        equals('''
```
hello world
```'''),
      );
    });

    test('test_processesExampleDirective_withLang', () async {
      await testBase._bootPackage(
        '''
/// {@example /examples/hello.txt lang=text}
''',
        files: {'examples/hello.txt': 'hello world'},
      );

      var doc = await testBase.libraryModel.processComment();

      testBase.expectNoWarnings();
      expect(
        doc,
        equals('''
```text
hello world
```'''),
      );
    });

    test('test_processesExampleDirective_withIndentKeep', () async {
      await testBase._bootPackage(
        '''
/// {@example /examples/hello.dart indent=keep}
''',
        files: {
          'examples/hello.dart': '  void main() {\n    print("hello");\n  }',
        },
      );

      var doc = await testBase.libraryModel.processComment();

      testBase.expectNoWarnings();
      expect(
        doc,
        equals('''
```dart
  void main() {
    print("hello");
  }
```'''),
      );
    });

    test('test_processesExampleDirective_inline_ignored', () async {
      await testBase._bootPackage(
        '''
/// This is an inline {@example /examples/hello.dart} directive.
''',
        files: {'examples/hello.dart': 'void main() => print("hello");'},
      );

      var doc = await testBase.libraryModel.processComment();

      testBase.expectNoWarnings();
      // It should NOT be replaced because it's not on its own line.
      expect(
        doc,
        equals('''
This is an inline {@example /examples/hello.dart} directive.'''),
      );
    });

    test('test_processesExampleDirective_withIndentStrip', () async {
      await testBase._bootPackage(
        '''
/// {@example /examples/hello.dart indent=strip}
''',
        files: {
          'examples/hello.dart': '  void main() {\n    print("hello");\n  }',
        },
      );

      var doc = await testBase.libraryModel.processComment();

      testBase.expectNoWarnings();
      expect(
        doc,
        equals('''
```dart
void main() {
  print("hello");
}
```'''),
      );
    });

    test(
      'test_processesExampleDirective_withIndentStrip_mixedWhitespace',
      () async {
        await testBase._bootPackage(
          '''
/// {@example /examples/hello.dart indent=strip}
''',
          files: {'examples/hello.dart': '  space\n\ttab\n  space'},
        );

        var doc = await testBase.libraryModel.processComment();

        expect(
          testBase.libraryModel,
          testBase.hasWarning(
            PackageWarning.invalidParameter,
            'Example contains non-space whitespace in indentation. Indentation stripping disabled to avoid incorrect formatting.',
          ),
        );
        expect(
          doc,
          equals('''
```dart
  space
\ttab
  space
```'''),
        );
      },
    );

    test('test_exampleDirective_missingFile', () async {
      await testBase._bootPackage('''
/// {@example /examples/non_existent.dart}
''');

      await testBase.libraryModel.processComment();

      expect(
        testBase.libraryModel,
        testBase.hasWarning(
          PackageWarning.missingExampleFile,
          '/examples/non_existent.dart',
        ),
      );
    });

    test('test_exampleDirective_missingFilePath', () async {
      await testBase._bootPackage('''
/// {@example}
''');

      await testBase.libraryModel.processComment();

      expect(
        testBase.libraryModel,
        testBase.hasWarning(
          PackageWarning.invalidParameter,
          'Must specify a file path for the @example directive.',
        ),
      );
    });

    test('test_exampleDirective_extraPositionalArguments', () async {
      await testBase._bootPackage(
        '''
/// {@example /examples/hello.dart extra1 extra2}
''',
        files: {'examples/hello.dart': 'void main() {}'},
      );

      await testBase.libraryModel.processComment();

      expect(
        testBase.libraryModel,
        testBase.hasWarning(
          PackageWarning.invalidParameter,
          'The {@example} directive only takes one positional argument (the file path). '
          'Ignoring extra arguments: extra1 extra2',
        ),
      );
    });

    test('test_processesExampleDirective_region_noRegionSpecified', () async {
      await testBase._bootPackage(
        '''
/// {@example /examples/hello.dart}
''',
        files: {
          'examples/hello.dart': '''
// #region main
void main() {
  // #region hello
  print('hello world');
  // #endregion hello
  exit(0); // force exit! #hide
}
// #endregion main
''',
        },
      );

      var doc = await testBase.libraryModel.processComment();

      testBase.expectNoWarnings();
      // Verify that no markers are stripped when embedding the entire file.
      expect(
        doc,
        equals('''
```dart
// #region main
void main() {
  // #region hello
  print('hello world');
  // #endregion hello
  exit(0); // force exit! #hide
}
// #endregion main
```'''),
      );
    });

    test('test_processesExampleDirective_region_extractsOuterRegion', () async {
      await testBase._bootPackage(
        '''
    /// {@example /examples/hello.dart#main}
    ''',
        files: {
          'examples/hello.dart': '''
// #region main
void main() {
  // #region hello
  print('hello world');
  // #endregion hello
  exit(0); // force exit! #hide
}
// #endregion main
''',
        },
      );
      var doc = await testBase.libraryModel.processComment();

      testBase.expectNoWarnings();
      // Verify it extracts the outer region and strips the nested markers and hidden
      // lines.
      expect(
        doc,
        equals('''
```dart
void main() {
  print('hello world');
}
```'''),
      );
    });

    test(
      'test_processesExampleDirective_region_extractsNestedRegion',
      () async {
        await testBase._bootPackage(
          '''
    /// {@example /examples/hello.dart#hello}
    ''',
          files: {
            'examples/hello.dart': '''
// #region main
void main() {
  // #region hello
  print('hello world');
  // #endregion hello
  exit(0); // force exit! #hide
}
// #endregion main
''',
          },
        );

        var doc = await testBase.libraryModel.processComment();

        testBase.expectNoWarnings();
        // Default indentation stripping should remove the 2 spaces from the extracted
        // block.
        expect(
          doc,
          equals('''
```dart
print('hello world');
```'''),
        );
      },
    );

    test(
      'test_processesExampleDirective_region_multipleSequentialRegions',
      () async {
        await testBase._bootPackage(
          '''
    /// {@example /examples/hello.dart#first} 
    /// 
    /// {@example /examples/hello.dart#second}
    ''',
          files: {
            'examples/hello.dart': '''
// #region first 
int a = 1; 
// #endregion first 
// #region second 
int b = 2; 
// #endregion second ''',
          },
        );

        var doc = await testBase.libraryModel.processComment();

        testBase.expectNoWarnings();
        expect(
          doc,
          equals('''
```dart
int a = 1; 
```

```dart
int b = 2; 
```'''),
        );
      },
    );

    test('test_processesExampleDirective_region_notFound', () async {
      await testBase._bootPackage(
        '''
    /// {@example /examples/hello.dart#non_existent_region} ''',
        files: {
          'examples/hello.dart': '''
  // #region main 
  void main() {} 
  // #endregion main ''',
        },
      );

      var doc = await testBase.libraryModel.processComment();
      expect(
        testBase.libraryModel,
        testBase.hasWarning(
          PackageWarning.missingExampleRegion,
          '/examples/hello.dart#non_existent_region',
        ),
      );

      expect(doc, equals(''));
    });

    test('test_processesExampleDirective_region_emptyFragment', () async {
      await testBase._bootPackage(
        '''
/// {@example /examples/hello.dart#}
''',
        files: {
          'examples/hello.dart': '''
// #region main
void main() {
  // #region hello
  print('hello world');
  // #endregion hello
  exit(0); // force exit! #hide
}
// #endregion main
''',
        },
      );

      var doc = await testBase.libraryModel.processComment();

      testBase.expectNoWarnings();
      // Verify that an empty fragment is treated identically to no fragment at
      // all, embedding the entire file without stripping any markers.
      expect(
        doc,
        equals('''
```dart
// #region main
void main() {
  // #region hello
  print('hello world');
  // #endregion hello
  exit(0); // force exit! #hide
}
// #endregion main
```'''),
      );
    });

    test('test_processesExampleDirective_region_empty', () async {
      await testBase._bootPackage(
        '''
    /// {@example /examples/hello.dart#empty_target} ''',
        files: {
          'examples/hello.dart': '''
          // #region main 
          void main() {} 
          // #endregion main 
          // #region empty_target
          // #endregion empty_target''',
        },
      );

      var doc = await testBase.libraryModel.processComment();

      testBase.expectNoWarnings();
      expect(doc, equals('```dart\n```'));
    });

    test('test_processesExampleDirective_region_unmatchedEndRegion', () async {
      await testBase._bootPackage(
        '''
    /// {@example /examples/hello.dart#main} ''',
        files: {
          'examples/hello.dart': '''
// #region main
void main() {} 
// #endregion 
void f(){}
// #endregion 
''',
        },
      );

      var doc = await testBase.libraryModel.processComment();

      expect(
        testBase.libraryModel,
        testBase.hasWarning(
          PackageWarning.invalidParameter,
          'Found #endregion without a matching #region in /examples/hello.dart at line 5.',
        ),
      );

      // Verify that the parser used best effort to extract the first closed
      // region and ignored the trailing code and extra marker.
      expect(
        doc,
        equals('''
```dart
void main() {} 
```'''),
      );
    });

    test('test_processesExampleDirective_region_unclosedRegion', () async {
      await testBase._bootPackage(
        '''
    /// {@example /examples/hello.dart#main} ''',
        files: {
          'examples/hello.dart': '''
// #region main
void main() {
  // #region nested
  print('hello');
  // #endregion nested
// End of file reached without closing the main tag''',
        },
      );

      var doc = await testBase.libraryModel.processComment();

      expect(
        testBase.libraryModel,
        testBase.hasWarning(
          PackageWarning.invalidParameter,
          'Unclosed #region(s) found in /examples/hello.dart: main',
        ),
      );

      // Verify that the parser used best effort to extract everything
      // from the opening tag to the end of the file, skipping the nested marker.
      expect(
        doc,
        equals('''
```dart
void main() {
  print('hello');
// End of file reached without closing the main tag
```'''),
      );
    });

    test('test_processesExampleDirective_region_mismatchedEndRegionName', () async {
      await testBase._bootPackage(
        '''
    /// {@example /examples/hello.dart#outer} ''',
        files: {
          'examples/hello.dart': '''
// #region outer
var a = 1;
// #region inner
var b = 2;
// #endregion outer
var c = 3;
// #endregion inner''',
        },
      );

      var doc = await testBase.libraryModel.processComment();

      expect(
        testBase.libraryModel,
        testBase.hasWarning(
          PackageWarning.invalidParameter,
          'Found #endregion labelled `outer` in /examples/hello.dart at line 5, '
          'but it closes `inner`, the innermost open region.',
        ),
      );

      // The label does not select the region to close, so `inner` is closed and
      // `outer` still runs to the last line.
      expect(
        doc,
        equals('''
```dart
var a = 1;
var b = 2;
var c = 3;
```'''),
      );
    });

    test('test_processesExampleDirective_region_unknownEndRegionName', () async {
      await testBase._bootPackage(
        '''
    /// {@example /examples/hello.dart#outer} ''',
        files: {
          'examples/hello.dart': '''
// #region outer
var a = 1;
// #endregion outr''',
        },
      );

      var doc = await testBase.libraryModel.processComment();

      expect(
        testBase.libraryModel,
        testBase.hasWarning(
          PackageWarning.invalidParameter,
          'Found #endregion labelled `outr` in /examples/hello.dart at line 3, '
          'but it closes `outer`, the innermost open region.',
        ),
      );

      expect(
        doc,
        equals('''
```dart
var a = 1;
```'''),
      );
    });

    test(
      'test_processesExampleDirective_region_languageAgnosticMarkers',
      () async {
        await testBase._bootPackage(
          '''
    /// {@example /examples/hello.dart#main} ''',
          files: {
            'examples/hello.dart': '''
#region main
void main() {
  <!-- #region nested -->
  print('hello HTML!');
  <!-- #endregion -->

  var sql = "-- #hide";
  var python = "# #region python_style";
  var pythonEnd = "# #endregion";
}
#endregion main''',
          },
        );

        var doc = await testBase.libraryModel.processComment();

        testBase.expectNoWarnings();
        // Verify that markers are stripped regardless of the comment style
        // (or lack thereof) preceding them, making them language-agnostic.
        expect(
          doc,
          equals('''
```dart
void main() {
  print('hello HTML!');

}
```'''),
        );
      },
    );

    test('test_processesExampleDirective_contentContainsCodeFence', () async {
      await testBase._bootPackage(
        '''
/// {@example /examples/snippet.md}
///
/// End text.
''',
        files: {
          'examples/snippet.md': '''
Install it:

```console
dart pub add foo
```''',
        },
      );

      var doc = await testBase.libraryModel.processComment();

      testBase.expectNoWarnings();
      // The generated fence must be longer than the fence inside the example.
      // Otherwise the example closes its own code block early, truncating the
      // example and leaving a dangling fence which swallows the text below.
      expect(
        doc,
        equals('''
````md
Install it:

```console
dart pub add foo
```
````

End text.'''),
      );
    });

    test(
      'test_processesExampleDirective_contentContainsLongerCodeFence',
      () async {
        await testBase._bootPackage(
          '''
/// {@example /examples/nested.md}
''',
          files: {
            'examples/nested.md': '''
````md
```dart
var x = 1;
```
````''',
          },
        );

        var doc = await testBase.libraryModel.processComment();

        testBase.expectNoWarnings();
        expect(
          doc,
          equals('''
`````md
````md
```dart
var x = 1;
```
````
`````'''),
        );
      },
    );

    test(
      'test_processesExampleDirective_contentContainsInlineBackticks',
      () async {
        await testBase._bootPackage(
          '''
/// {@example /examples/inline.md}
''',
          files: {
            'examples/inline.md': 'Pass the `--flag` option, or ``` to fence.',
          },
        );

        var doc = await testBase.libraryModel.processComment();

        testBase.expectNoWarnings();
        // Only a run at the start of a line can close a block, so backticks in the
        // middle of a line must not widen the fence.
        expect(
          doc,
          equals('''
```md
Pass the `--flag` option, or ``` to fence.
```'''),
        );
      },
    );

    test('test_exampleDirective_langWithBacktick', () async {
      await testBase._bootPackage(
        '''
/// {@example /examples/hello.dart lang=da`rt}
''',
        files: {'examples/hello.dart': 'void main() {}'},
      );

      var doc = await testBase.libraryModel.processComment();

      expect(
        testBase.libraryModel,
        testBase.hasWarning(
          PackageWarning.invalidParameter,
          'The `lang` argument of the {@example ...} directive may not contain '
          'a backtick; ignoring it (da`rt).',
        ),
      );
      expect(
        doc,
        equals('''
```dart
void main() {}
```'''),
      );
    });
  });
}

class _ExampleDirectiveTest extends DocumentationCommentTestBase {
  Future<void> _bootPackage(
    String comment, {
    Map<String, String> files = const {},
    String libraryPath = 'lib/a.dart',
  }) async {
    projectRoot = utils.writePackage(packageName, resourceProvider);
    var pathContext = resourceProvider.pathContext;

    for (var MapEntry(key: path, value: content) in files.entries) {
      _writeFile(path, content);
    }

    _writeFile(libraryPath, '$comment\nlibrary;');

    packageGraph = await utils.bootBasicPackage(
      projectRoot.path,
      packageMetaProvider,
    );

    var expectedPath = pathContext.normalize(
      pathContext.join(projectRoot.path, libraryPath),
    );
    libraryModel = packageGraph.defaultPackage.libraries.firstWhere(
      (l) => pathContext.normalize(l.sourceFileName) == expectedPath,
    );
  }

  void _writeFile(String path, String content) {
    var pathParts = path.split('/');
    var currentFolder = projectRoot;
    for (var i = 0; i < pathParts.length - 1; i++) {
      if (pathParts[i].isEmpty) continue;
      currentFolder = currentFolder.getFolder(pathParts[i]);
    }
    currentFolder.getFile(pathParts.last).writeAsStringSync(content);
  }
}

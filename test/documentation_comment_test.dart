// Copyright (c) 2020, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

import 'package:dartdoc/src/warnings.dart';
import 'package:test/test.dart';

import 'documentation_comment_test_base.dart';

void main() {
  group('DocumentationCommentTest', () {
    late _DocumentationCommentTest testBase;

    setUp(() async {
      testBase = _DocumentationCommentTest();
      await testBase.setUp();
    });

    test('test_removesTripleSlashes', () async {
      await testBase.writePackageWithCommentedLibrary('''
/// Text.
/// More text.
''');
      var doc = testBase.libraryModel.documentation;

      expect(
        doc,
        equals('''
Text.
More text.'''),
      );
    });

    test('test_removesSpaceAfterTripleSlashes', () async {
      await testBase.writePackageWithCommentedLibrary('''
///  Text.
///    More text.
''');
      var doc = testBase.libraryModel.documentation;

      // TODO(srawlins): Actually, the three spaces before 'More' is perhaps not
      // the best fit. Should it only be two, to match the indent from the first
      // line's "Text"?
      expect(
        doc,
        equals('''
Text.
   More text.'''),
      );
    });

    test('test_leavesBlankLines', () async {
      await testBase.writePackageWithCommentedLibrary('''
/// Text.
///
/// More text.
''');
      var doc = testBase.libraryModel.documentation;

      expect(
        doc,
        equals('''
Text.

More text.'''),
      );
    });

    test('test_processesAnimationDirective', () async {
      await testBase.writePackageWithCommentedLibrary('''
/// Text.
///
/// {@animation 100 200 http://host/path/to/video.mp4 id=barHerderAnimation}
///
/// End text.
''');
      var doc = testBase.libraryModel.documentation;

      testBase.expectNoWarnings();
      expect(
        doc,
        equals('''
Text.


<div style="position: relative;">
  <div id="barHerderAnimation_play_button_"
       onclick="var barHerderAnimation = document.getElementById('barHerderAnimation');
                if (barHerderAnimation.paused) {
                  barHerderAnimation.play();
                  this.style.display = 'none';
                } else {
                  barHerderAnimation.pause();
                  this.style.display = 'block';
                }"
       style="position:absolute;
              width:100px;
              height:200px;
              z-index:100000;
              background-position: center;
              background-repeat: no-repeat;
              background-image: url(static-assets/play_button.svg);">
  </div>
  <video id="barHerderAnimation"
         style="width:100px; height:200px;"
         onclick="var barHerderAnimation_play_button_ = document.getElementById('barHerderAnimation_play_button_');
                  if (this.paused) {
                    this.play();
                    barHerderAnimation_play_button_.style.display = 'none';
                  } else {
                    this.pause();
                    barHerderAnimation_play_button_.style.display = 'block';
                  }" loop>
    <source src="http://host/path/to/video.mp4" type="video/mp4"/>
  </video>
</div>



End text.'''),
      );
    });

    test('test_rendersUnnamedAnimation', () async {
      await testBase.writePackageWithCommentedLibrary('''
/// First line.
///
/// {@animation 100 200 http://host/path/to/video.mp4}
''');
      var doc = testBase.libraryModel.documentation;

      testBase.expectNoWarnings();
      expect(doc, contains('<video id="animation_1"'));
    });

    test('test_rendersNamedAnimation', () async {
      await testBase.writePackageWithCommentedLibrary('''
/// First line.
///
/// {@animation 100 200 http://host/path/to/video.mp4 id=namedAnimation}
''');
      var doc = testBase.libraryModel.documentation;

      testBase.expectNoWarnings();
      expect(doc, contains('<video id="namedAnimation"'));
    });

    test('test_rendersNamedAnimation_outOfOrder', () async {
      await testBase.writePackageWithCommentedLibrary('''
/// First line.
///
/// {@animation 100 200 id=namedAnimation http://host/path/to/video.mp4}
''');
      var doc = testBase.libraryModel.documentation;

      testBase.expectNoWarnings();
      expect(doc, contains('<video id="namedAnimation"'));
    });

    test('test_rendersNamedAnimationWithDoubleQuotes', () async {
      await testBase.writePackageWithCommentedLibrary('''
/// First line.
///
/// {@animation 100 200 http://host/path/to/video.mp4 id="namedAnimation"}
''');
      var doc = testBase.libraryModel.documentation;

      testBase.expectNoWarnings();
      expect(doc, contains('<video id="namedAnimation"'));
    });

    test('test_rendersNamedAnimationWithSingleQuotes', () async {
      await testBase.writePackageWithCommentedLibrary('''
/// First line.
///
/// {@animation 100 200 http://host/path/to/video.mp4 id='namedAnimation'}
''');
      var doc = testBase.libraryModel.documentation;

      testBase.expectNoWarnings();
      expect(doc, contains('<video id="namedAnimation"'));
    });

    test('test_rendersMultipleAnimationsUsingUniqueIds', () async {
      await testBase.writePackageWithCommentedLibraries([
        (
          'a.dart',
          '''
/// First line.
///
/// {@animation 100 200 http://host/path/to/video.mp4}
/// {@animation 100 200 http://host/path/to/video2.mp4}
''',
        ),
        // A second element with unnamed animations requires unique IDs as well.
        (
          'b.dart',
          '''
/// First line.
///
/// {@animation 100 200 http://host/path/to/video.mp4}
/// {@animation 100 200 http://host/path/to/video2.mp4}
''',
        ),
      ]);
      var docA = await testBase.libraryModel.processComment();
      var docB =
          testBase.packageGraph.defaultPackage.libraries[1].documentation;

      testBase.expectNoWarnings();
      expect(docA, contains('<video id="animation_3"'));
      expect(docA, contains('<video id="animation_4"'));
      expect(docB, contains('<video id="animation_1"'));
      expect(docB, contains('<video id="animation_2"'));
    });

    test('test_docImport', () async {
      await testBase.writePackageWithCommentedLibrary('''
/// Text.
///
/// @docImport 'dart:async' as async;
///
/// End text.
''');
      var doc = testBase.libraryModel.documentation;

      expect(
        doc,
        equals('''
Text.



End text.'''),
      );
    });

    test('test_docImport_onlyLine', () async {
      await testBase.writePackageWithCommentedLibrary('''
/// @docImport 'dart:async' as async;
''');
      var doc = testBase.libraryModel.documentation;

      expect(doc, equals(''));
    });

    test('test_docImport_onlyLine_moreWhitespace', () async {
      await testBase.writePackageWithCommentedLibrary('''
///   @docImport   'dart:async'   as   async;
''');
      var doc = testBase.libraryModel.documentation;

      expect(doc, equals(''));
    });

    test('test_docImport_consecutiveLines', () async {
      await testBase.writePackageWithCommentedLibrary('''
/// @docImport 'dart:async' as async;
/// @docImport 'dart:isolate' as isolate;
/// @docImport 'dart:math' as math;
''');
      var doc = testBase.libraryModel.documentation;

      expect(doc, equals(''));
    });

    test('test_docImport_multipleLines', () async {
      await testBase.writePackageWithCommentedLibrary('''
/// One.
/// @docImport 'dart:async' as async;
/// Two.
/// @docImport 'dart:isolate' as isolate;
/// Three.
''');
      var doc = testBase.libraryModel.documentation;

      expect(
        doc,
        equals('''
One.

Two.

Three.'''),
      );
    });

    test('test_docImport_precedingText', () async {
      await testBase.writePackageWithCommentedLibrary('''
// Copyright such-and-such.

/// @docImport 'dart:async' as async;
''');
      var doc = testBase.libraryModel.documentation;

      expect(doc, equals(''));
    });

    test('test_docImport_overshoot', () async {
      // Force \r\n line endings to simulate index drift if the analyzer normalizes it to \n.
      // We use many lines to ensure the shift overshoots the string length and throws RangeError.
      var lines = List.generate(50, (i) => '/// Line $i').join('\n');
      await testBase.writePackageWithCommentedLibrary(
        '''
$lines
/// @docImport 'dart:async' as async;
'''
            .replaceAll('\n', '\r\n'),
      );
      var doc = testBase.libraryModel.documentation;

      expect(doc, List.generate(50, (i) => 'Line $i').join('\n'));
    });

    test('test_docImport_ignoreLine', () async {
      await testBase.writePackageWithCommentedLibrary('''
var x = 1;
/// Line 1
// ignore: something
/// Line 2
/// @docImport 'dart:async' as async;
''');
      var doc = testBase.libraryModel.documentation;

      expect(doc, '''
Line 1
Line 2''');
    });

    test('test_docImport_ignoreLine_justBeforeDocImport', () async {
      await testBase.writePackageWithCommentedLibrary('''
/// Line 1
/// Line 2
// ignore: something
/// @docImport 'dart:async' as async;
''');
      var doc = testBase.libraryModel.documentation;

      expect(doc, '''
Line 1
Line 2''');
    });

    test('test_docImport_ignoreBlock', () async {
      await testBase.writePackageWithCommentedLibrary('''
/// Line 1
/// Line 2
/* ignore: something */
/// @docImport 'dart:async' as async;
''');
      var doc = testBase.libraryModel.documentation;

      expect(doc, '''
Line 1
Line 2''');
    });

    test('test_docImport_blockForm', () async {
      await testBase.writePackageWithCommentedLibrary('''
/** Line 1
 * Line 2
 @docImport 'dart:async' as async;
 */
''');
      var doc = testBase.libraryModel.documentation;

      expect(doc, '''
Line 1
Line 2''');
    });

    test('test_docImport_blockForm2', () async {
      await testBase.writePackageWithCommentedLibrary('''
/** Line 1
 * Line 2
 @docImport 'dart:async' as async;
 @docImport 'dart:math' as math;
 */
''');
      var doc = testBase.libraryModel.documentation;

      expect(doc, '''
Line 1
Line 2''');
    });

    test('test_docImport_blockForm_interleavedComment', () async {
      await testBase.writePackageWithCommentedLibrary('''
/** Line 1
 * Line 2
 /* ignore: something */
 @docImport 'dart:async' as async;
 */
''');
      var doc = testBase.libraryModel.documentation;

      expect(doc, '''
Line 1
Line 2
/* ignore: something */''');
    });

    test('test_animationDirectiveHasFewerThanThreeArguments', () async {
      await testBase.writePackageWithCommentedLibrary('''
/// Text.
///
/// {@animation 100 http://host/path/to/video.mp4 id=barHerderAnimation}
///
/// End text.
''');

      expect(
        testBase.libraryModel,
        testBase.hasInvalidParameterWarning(
          'Invalid @animation directive, "{@animation 100 '
          'http://host/path/to/video.mp4 id=barHerderAnimation}"\n'
          'Animation directives must be of the form "{@animation WIDTH '
          'HEIGHT URL [id=ID]}"',
        ),
      );
    });

    test('test_animationDirectiveHasMoreThanFourArguments', () async {
      await testBase.writePackageWithCommentedLibrary('''
/// Text.
///
/// {@animation 100 200 300 400 http://host/path/to/video.mp4 id=barHerderAnimation}
///
/// End text.
''');

      expect(
        testBase.libraryModel,
        testBase.hasInvalidParameterWarning(
          'Invalid @animation directive, "{@animation 100 200 300 400 '
          'http://host/path/to/video.mp4 id=barHerderAnimation}"\n'
          'Animation directives must be of the form "{@animation WIDTH '
          'HEIGHT URL [id=ID]}"',
        ),
      );
    });

    test('test_animationDirectiveHasNonUniqueIdentifier', () async {
      await testBase.writePackageWithCommentedLibrary('''
/// Text.
///
/// {@animation 100 200 http://host/path/to/video.mp4 id=barHerderAnimation}
/// {@animation 100 200 http://host/path/to/video.mpg id=barHerderAnimation}
///
/// End text.
''');

      expect(
        testBase.libraryModel,
        testBase.hasInvalidParameterWarning(
          'An animation has a non-unique identifier, '
          '"barHerderAnimation". Animation identifiers must be unique.',
        ),
      );
    });

    test('test_animationDirectiveHasAnInvalidIdentifier', () async {
      await testBase.writePackageWithCommentedLibrary('''
/// Text.
///
/// {@animation 100 200 http://host/path/to/video.mp4 id=not-valid}
///
/// End text.
''');

      expect(
        testBase.libraryModel,
        testBase.hasInvalidParameterWarning(
          'An animation has an invalid identifier, "not-valid". The '
          'identifier can only contain letters, numbers and underscores, and '
          'must not begin with a number.',
        ),
      );
    });

    test('test_animationDirectiveHasMalformedWidth', () async {
      await testBase.writePackageWithCommentedLibrary('''
/// Text.
///
/// {@animation 100px 200 http://host/path/to/video.mp4 id=barHerderAnimation}
///
/// End text.
''');

      expect(
        testBase.libraryModel,
        testBase.hasInvalidParameterWarning(
          'An animation has an invalid width (barHerderAnimation), '
          '"100px". The width must be an integer.',
        ),
      );
    });

    test('test_animationDirectiveHasMalformedHeight', () async {
      await testBase.writePackageWithCommentedLibrary('''
/// Text.
///
/// {@animation 100 200px http://host/path/to/video.mp4 id=barHerderAnimation}
///
/// End text.
''');

      expect(
        testBase.libraryModel,
        testBase.hasInvalidParameterWarning(
          'An animation has an invalid height (barHerderAnimation), '
          '"200px". The height must be an integer.',
        ),
      );
    });

    test('test_animationDirectiveHasUnknownParameter', () async {
      await testBase.writePackageWithCommentedLibrary('''
/// Text.
///
/// {@animation 100 200 http://host/path/to/video.mp4 name=barHerderAnimation}
///
/// End text.
''');

      expect(
        testBase.libraryModel,
        testBase.hasInvalidParameterWarning(
          'The {@animation ...} directive was called with invalid '
          'parameters. FormatException: Could not find an option named',
        ),
      );
    });

    test('test_processesTemplateDirective', () async {
      await testBase.writePackageWithCommentedLibrary('''
/// Text.
///
/// {@template abc}
/// Template text.
/// {@endtemplate}
///
/// End text.
''');
      var doc = await testBase.libraryModel.processComment();

      testBase.expectNoWarnings();
      expect(
        doc,
        equals('''
Text.

{@macro abc}

End text.'''),
      );
    });

    test('test_processesLeadingTemplateDirective', () async {
      await testBase.writePackageWithCommentedLibrary('''
/// {@template abc}
/// Template text.
/// {@endtemplate}
///
/// End text.
''');
      var doc = await testBase.libraryModel.processComment();

      testBase.expectNoWarnings();
      expect(
        doc,
        equals('''
{@macro abc}

End text.'''),
      );
    });

    test('test_processesTrailingTemplateDirective', () async {
      await testBase.writePackageWithCommentedLibrary('''
/// Text.
///
/// {@template abc}
/// Template text.
/// {@endtemplate}
''');
      var doc = await testBase.libraryModel.processComment();

      testBase.expectNoWarnings();
      expect(
        doc,
        equals('''
Text.

{@macro abc}'''),
      );
    });

    test('test_processesTemplateDirectiveWithoutBlankLineFollowing', () async {
      await testBase.writePackageWithCommentedLibrary('''
/// Text.
///
/// {@template abc}
/// Template text.
/// {@endtemplate}
/// End text.
''');
      var doc = await testBase.libraryModel.processComment();

      testBase.expectNoWarnings();
      expect(
        doc,
        equals('''
Text.

{@macro abc}
End text.'''),
      );
    });

    test('test_allowsWhitespaceAroundTemplateDirectiveName', () async {
      await testBase.writePackageWithCommentedLibrary('''
/// {@template    abc    }
/// Template text.
/// {@endtemplate}
''');
      var doc = await testBase.libraryModel.processComment();

      testBase.expectNoWarnings();
      expect(doc, equals('{@macro abc}'));
    });

    test('test_leavesInjectHtmlDirectiveUnprocessedWhenDisabled', () async {
      await testBase.writePackageWithCommentedLibrary('''
/// Text.
///
/// {@inject-html}<script></script>{@end-inject-html}
''');
      var doc = testBase.libraryModel.documentation;

      testBase.expectNoWarnings();
      expect(
        doc,
        equals('''
Text.

{@inject-html}<script></script>{@end-inject-html}'''),
      );
    });

    test('test_leavesToolUnprocessedWhenDisabled', () async {
      await testBase.writePackageWithCommentedLibrary('''
/// Text.
///
/// {@tool date}{@end-tool}
''');
      var doc = testBase.libraryModel.documentation;

      testBase.expectNoWarnings();
      expect(
        doc,
        equals('''
Text.

{@tool date}{@end-tool}'''),
      );
    });

    test('test_processesInjectHtmlDirectiveWhenEnabled', () async {
      await testBase.writePackageWithCommentedLibrary(
        additionalArguments: ['--inject-html'],
        '''
/// Text.
///
/// {@inject-html}<script></script>{@end-inject-html}
''',
      );
      testBase.libraryModel =
          testBase.packageGraph.defaultPackage.libraries.first;
      var doc = testBase.libraryModel.documentation;

      testBase.expectNoWarnings();
      expect(
        doc,
        equals('''
Text.


<dartdoc-html>6829def5ec06d211fa90fe69a58213ae901f3ee4</dartdoc-html>
'''),
      );
    });

    test('test_processesYoutubeDirective', () async {
      await testBase.writePackageWithCommentedLibrary('''
/// Text.
///
/// {@youtube 100 200 https://www.youtube.com/watch?v=oHg5SJYRHA0}
///
/// End text.
''');
      var doc = testBase.libraryModel.documentation;

      testBase.expectNoWarnings();
      expect(
        doc,
        matches(
          RegExp(
            '^Text.\n\n+'
            r'<iframe src="https://www.youtube.com/embed/oHg5SJYRHA0\?rel=0".*</iframe>\s*\n\n+'
            r'End text.$',
            multiLine: true,
            dotAll: true,
          ),
        ),
      );
    });

    test('test_processesLeadingYoutubeDirective', () async {
      await testBase.writePackageWithCommentedLibrary('''
/// {@youtube 100 200 https://www.youtube.com/watch?v=oHg5SJYRHA0}
///
/// End text.
''');
      var doc = testBase.libraryModel.documentation;

      testBase.expectNoWarnings();
      expect(
        doc,
        matches(
          RegExp(
            r'<iframe src="https://www.youtube.com/embed/oHg5SJYRHA0\?rel=0".*</iframe>\s*\n\n+'
            r'End text.$',
            multiLine: true,
            dotAll: true,
          ),
        ),
      );
    });

    test('test_processesTrailingYoutubeDirective', () async {
      await testBase.writePackageWithCommentedLibrary('''
/// Text.
///
/// {@youtube 100 200 https://www.youtube.com/watch?v=oHg5SJYRHA0}
''');
      var doc = testBase.libraryModel.documentation;

      testBase.expectNoWarnings();
      expect(
        doc,
        matches(
          RegExp(
            '^Text.\n\n+'
            r'<iframe src="https://www.youtube.com/embed/oHg5SJYRHA0\?rel=0".*</iframe>\s*$',
            multiLine: true,
            dotAll: true,
          ),
        ),
      );
    });

    test('test_youtubeDirectiveHasLessThanThreeArguments', () async {
      await testBase.writePackageWithCommentedLibrary(
        '/// {@youtube 100 https://www.youtube.com/watch?v=oHg5SJYRHA0}',
      );

      expect(
        testBase.libraryModel,
        testBase.hasInvalidParameterWarning(
          'Invalid @youtube directive, '
          '"{@youtube 100 https://www.youtube.com/watch?v=oHg5SJYRHA0}"\n'
          'YouTube directives must be of the form '
          '"{@youtube WIDTH HEIGHT URL}"',
        ),
      );
    });

    test('test_youtubeDirectiveHasMoreThanThreeArguments', () async {
      await testBase.writePackageWithCommentedLibrary(
        '/// {@youtube 100 200 300 https://www.youtube.com/watch?v=oHg5SJYRHA0}',
      );

      expect(
        testBase.libraryModel,
        testBase.hasInvalidParameterWarning(
          'Invalid @youtube directive, '
          '"{@youtube 100 200 300 https://www.youtube.com/watch?v=oHg5SJYRHA0}"\n'
          'YouTube directives must be of the form '
          '"{@youtube WIDTH HEIGHT URL}"',
        ),
      );
    });

    test('test_youtubeDirectiveHasMalformedWidth', () async {
      await testBase.writePackageWithCommentedLibrary(
        '/// {@youtube 100px 200 https://www.youtube.com/watch?v=oHg5SJYRHA0}',
      );

      expect(
        testBase.libraryModel,
        testBase.hasInvalidParameterWarning(
          'A @youtube directive has an invalid width, "100px". '
          'The width must be a positive integer.',
        ),
      );
    });

    test('test_youtubeDirectiveHasNegativeWidth', () async {
      await testBase.writePackageWithCommentedLibrary(
        '/// {@youtube -100 200 https://www.youtube.com/watch?v=oHg5SJYRHA0}',
      );

      expect(
        testBase.libraryModel,
        testBase.hasInvalidParameterWarning(
          'The {@youtube ...} directive was called with invalid '
          'parameters. FormatException: Could not find an option with '
          'short name "-1".',
        ),
      );
    });

    test('test_youtubeDirectiveHasMalformedHeight', () async {
      await testBase.writePackageWithCommentedLibrary(
        '/// {@youtube 100 200px https://www.youtube.com/watch?v=oHg5SJYRHA0}',
      );

      expect(
        testBase.libraryModel,
        testBase.hasInvalidParameterWarning(
          'A @youtube directive has an invalid height, "200px". The height '
          'must be a positive integer.',
        ),
      );
    });

    test('test_youtubeDirectiveHasNegativeHeight', () async {
      await testBase.writePackageWithCommentedLibrary(
        '/// {@youtube 100 -200 https://www.youtube.com/watch?v=oHg5SJYRHA0}',
      );

      expect(
        testBase.libraryModel,
        testBase.hasInvalidParameterWarning(
          'The {@youtube ...} directive was called with invalid '
          'parameters. FormatException: Could not find an option with '
          'short name "-2".',
        ),
      );
    });

    test('test_youtubeDirectiveHasInvalidUrl', () async {
      await testBase.writePackageWithCommentedLibrary(
        '/// {@youtube 100 200 https://www.not-youtube.com/watch?v=oHg5SJYRHA0}',
      );

      expect(
        testBase.libraryModel,
        testBase.hasInvalidParameterWarning(
          'A @youtube directive has an invalid URL: '
          '"https://www.not-youtube.com/watch?v=oHg5SJYRHA0". Supported '
          'YouTube URLs have the following format: '
          'https://www.youtube.com/watch?v=oHg5SJYRHA0.',
        ),
      );
    });

    test('test_youtubeDirectiveHasUrlWithExtraQueryParameters', () async {
      await testBase.writePackageWithCommentedLibrary(
        '/// {@youtube 100 200 https://www.not-youtube.com/watch?v=oHg5SJYRHA0&a=1}',
      );

      expect(
        testBase.libraryModel,
        testBase.hasInvalidParameterWarning(
          'A @youtube directive has an invalid URL: '
          '"https://www.not-youtube.com/watch?v=oHg5SJYRHA0&a=1". '
          'Supported YouTube URLs have the following format: '
          'https://www.youtube.com/watch?v=oHg5SJYRHA0.',
        ),
      );
    });

    // TODO(srawlins): More unit tests: @tool.
  });
}

class _DocumentationCommentTest extends DocumentationCommentTestBase {
  Matcher hasInvalidParameterWarning(String message) =>
      hasWarning(PackageWarning.invalidParameter, message);
}

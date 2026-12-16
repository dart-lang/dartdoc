// Copyright (c) 2026, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

import 'package:analyzer_testing/utilities/extensions/resource_provider.dart';
import 'package:dartdoc/src/element_type.dart';
import 'package:dartdoc/src/model/model.dart';
import 'package:dartdoc/src/warnings.dart';
import 'package:test/test.dart';

import 'dartdoc_test_base.dart';
import 'src/test_descriptor_utils.dart' as d;
import 'src/utils.dart';

void main() {
  // Tests that URLs from `dartdoc_options.yaml` which are not plain http(s)
  // URLs, including those of a dependency, produce no link and are never
  // written into the generated HTML unescaped.
  group('OptionUrlsTest', () {
    late _OptionUrlsTest testBase;

    setUp(() async {
      testBase = _OptionUrlsTest();
      await testBase.setUp();
    });

    // A dependency's `linkTo.url` is the prefix of every link to its elements
    // from the package being documented.
    test('test_linkToUrl_dependency_validUrl_isLinked', () async {
      var graph = await testBase.bootPackageWithDependency(
        depDartdocOptions: '''
dartdoc:
  linkTo:
    url: 'https://docs.example.com/%n%/%v%'
''',
        libraryContent: '''
import 'package:other_dep/other.dart';
OtherType makeOther() => OtherType();
''',
      );
      var makeOther = graph.libraries
          .named('victim')
          .functions
          .named('makeOther');

      expect(
        graph.packageMap['other_dep']!.documentedWhere,
        DocumentLocation.remote,
      );
      expect(
        makeOther.modelType.returnType.linkedName,
        '<a href="https://docs.example.com/other_dep/0.0.1/other/OtherType-class.html">'
        'OtherType</a>',
      );
      expect(graph.packageWarningCounter.hasWarnings, isFalse);
    });

    test('test_linkToUrl_dependency_attributeBreakout_isNotLinked', () async {
      var graph = await testBase.bootPackageWithDependency(
        depDartdocOptions:
            '''
dartdoc:
  linkTo:
    url: '${_OptionUrlsTest.attributeBreakingUrl}'
''',
        libraryContent: '''
import 'package:other_dep/other.dart';
OtherType makeOther() => OtherType();
''',
      );
      var makeOther = graph.libraries
          .named('victim')
          .functions
          .named('makeOther');

      expect(
        graph.packageMap['other_dep']!.documentedWhere,
        DocumentLocation.missing,
      );
      expect(makeOther.modelType.returnType.linkedName, 'OtherType');
      expect(
        makeOther.modelType.returnType.linkedName,
        isNot(contains('onerror')),
      );
      expect(
        graph,
        testBase.hasInvalidUrlWarning(
          graph,
          "linkTo.url '${_OptionUrlsTest.attributeBreakingUrl}'",
        ),
      );
      expect(
        graph,
        testBase.hasInvalidUrlWarning(graph, 'in package:other_dep'),
      );
    });

    test('test_linkToUrl_dependency_javascriptScheme_isNotLinked', () async {
      var graph = await testBase.bootPackageWithDependency(
        depDartdocOptions: '''
dartdoc:
  linkTo:
    url: 'javascript:alert(1)//'
''',
        libraryContent: '''
import 'package:other_dep/other.dart';
OtherType makeOther() => OtherType();
''',
      );
      var makeOther = graph.libraries
          .named('victim')
          .functions
          .named('makeOther');

      expect(
        graph.packageMap['other_dep']!.documentedWhere,
        DocumentLocation.missing,
      );
      expect(makeOther.modelType.returnType.linkedName, 'OtherType');
      expect(
        graph,
        testBase.hasInvalidUrlWarning(
          graph,
          "linkTo.url 'javascript:alert(1)//'",
        ),
      );
    });

    test(
      'test_linkToUrl_dependency_attributeBreakout_enumValueIsNotLinked',
      () async {
        var graph = await testBase.bootPackageWithDependency(
          depDartdocOptions:
              '''
dartdoc:
  linkTo:
    url: '${_OptionUrlsTest.attributeBreakingUrl}'
''',
          libraryContent: '''
import 'package:other_dep/other.dart';
OtherEnum pick() => OtherEnum.a;
''',
        );
        var pick = graph.libraries.named('victim').functions.named('pick');
        var otherEnum =
            (pick.modelType.returnType as DefinedElementType).modelElement
                as Enum;
        var a = otherEnum.publicEnumValues.named('a');

        expect(a.href, isNull);
        expect(a.linkedName, 'a');
      },
    );

    test(
      'test_linkToUrl_dependency_attributeBreakout_docReferenceIsNotLinked',
      () async {
        var graph = await testBase.bootPackageWithDependency(
          depDartdocOptions:
              '''
dartdoc:
  linkTo:
    url: '${_OptionUrlsTest.attributeBreakingUrl}'
''',
          libraryContent: '''
import 'package:other_dep/other.dart';
/// Returns an [OtherType].
OtherType makeOther() => OtherType();
''',
        );
        var makeOther = graph.libraries
            .named('victim')
            .functions
            .named('makeOther');

        expect(makeOther.documentationAsHtml, isNot(contains('onerror')));
        expect(makeOther.documentationAsHtml, isNot(contains('<a ')));
      },
    );

    // A dependency's `linkToSource.uriTemplate` is used for the "view source"
    // link of its elements re-exported by the package being documented.
    test('test_linkToSource_dependency_validUrl_isLinked', () async {
      var graph = await testBase.bootPackageWithDependency(
        depDartdocOptions: '''
dartdoc:
  linkToSource:
    root: '.'
    uriTemplate: 'https://example.com/src/%f%#L%l%'
''',
        libraryContent: '''
export 'package:other_dep/other.dart';
''',
      );
      var otherType = graph.libraries
          .named('victim')
          .classes
          .named('OtherType');

      expect(otherType.sourceHref, 'https://example.com/src/lib/other.dart#L1');
      expect(graph.packageWarningCounter.hasWarnings, isFalse);
    });

    test('test_linkToSource_dependency_attributeBreakout_isNotLinked', () async {
      var graph = await testBase.bootPackageWithDependency(
        depDartdocOptions:
            '''
dartdoc:
  linkToSource:
    root: '.'
    uriTemplate: '${_OptionUrlsTest.attributeBreakingUrl}%f%'
''',
        libraryContent: '''
export 'package:other_dep/other.dart';
''',
      );
      var otherType = graph.libraries
          .named('victim')
          .classes
          .named('OtherType');

      expect(otherType.sourceHref, isEmpty);
      expect(otherType.hasSourceHref, isFalse);
      expect(
        otherType.instanceMethods.named('otherMethod').sourceHref,
        isEmpty,
      );
      expect(
        graph,
        testBase.hasInvalidUrlWarning(
          graph,
          "linkToSource.uriTemplate '${_OptionUrlsTest.attributeBreakingUrl}%f%'",
        ),
      );
      expect(
        graph,
        testBase.hasInvalidUrlWarning(graph, 'in package:other_dep'),
      );
    });

    test('test_linkToSource_dependency_javascriptScheme_isNotLinked', () async {
      var graph = await testBase.bootPackageWithDependency(
        depDartdocOptions: '''
dartdoc:
  linkToSource:
    root: '.'
    uriTemplate: 'javascript:alert(1)//%f%'
''',
        libraryContent: '''
export 'package:other_dep/other.dart';
''',
      );
      var otherType = graph.libraries
          .named('victim')
          .classes
          .named('OtherType');

      expect(otherType.sourceHref, isEmpty);
      expect(
        graph,
        testBase.hasInvalidUrlWarning(
          graph,
          "linkToSource.uriTemplate 'javascript:alert(1)//%f%'",
        ),
      );
    });

    // The package's own options are validated too.
    test('test_linkToSource_ownPackage_attributeBreakout_isNotLinked', () async {
      var graph = await testBase.bootPackageWithDependency(
        depDartdocOptions: '',
        dartdocOptions:
            '''
dartdoc:
  linkToSource:
    root: '.'
    uriTemplate: '${_OptionUrlsTest.attributeBreakingUrl}%f%'
''',
        libraryContent: '''
class C {}
''',
      );
      var c = graph.libraries.named('victim').classes.named('C');

      expect(c.sourceHref, isEmpty);
      expect(
        graph,
        testBase.hasInvalidUrlWarning(
          graph,
          "linkToSource.uriTemplate '${_OptionUrlsTest.attributeBreakingUrl}%f%'",
        ),
      );
      expect(
        graph,
        testBase.hasInvalidUrlWarning(graph, 'in package:test_package'),
      );
    });

    test(
      'test_linkToSource_ownPackage_validUrl_isEscapedForAttribute',
      () async {
        var graph = await testBase.bootPackageWithDependency(
          depDartdocOptions: '',
          dartdocOptions: '''
dartdoc:
  linkToSource:
    root: '.'
    uriTemplate: 'https://example.com/src?f=%f%&l=%l%'
''',
          libraryContent: '''
class C {}
''',
        );
        var c = graph.libraries.named('victim').classes.named('C');

        expect(
          c.sourceHref,
          'https://example.com/src?f=lib/victim.dart&amp;l=1',
        );
      },
    );

    test('test_linkToSource_ownPackage_invalidRevision_isNamedInWarning', () async {
      var graph = await testBase.bootPackageWithDependency(
        depDartdocOptions: '',
        dartdocOptions: '''
dartdoc:
  linkToSource:
    root: '.'
    uriTemplate: 'https://example.com/src/%r%/%f%'
''',
        libraryContent: '''
class C {}
''',
        additionalArguments: [
          '--link-to-source-revision',
          _OptionUrlsTest.attributeBreakingUrl,
        ],
      );
      var c = graph.libraries.named('victim').classes.named('C');

      expect(c.sourceHref, isEmpty);
      expect(
        graph,
        testBase.hasInvalidUrlWarning(
          graph,
          "linkToSource.uriTemplate 'https://example.com/src/%r%/%f%' "
          "with revision '${_OptionUrlsTest.attributeBreakingUrl}' in package:test_package",
        ),
      );
    });
  });
}

class _OptionUrlsTest extends DartdocTestBase {
  _OptionUrlsTest()
    : super(
        libraryName: 'victim',
        pubDependencyPaths: const {'other_dep': './vendor/other_dep'},
      );

  /// Breaks out of an `href="..."` attribute if written into HTML unescaped.
  static const attributeBreakingUrl = 'x"><img src=x onerror=alert(1)><a x="';

  /// Boots the package being documented with a dependency `other_dep` whose
  /// `dartdoc_options.yaml` is [depDartdocOptions].
  ///
  /// `other_dep` has one library, `lib/other.dart`, declaring `OtherType` with
  /// a method `otherMethod`, and `OtherEnum` with values `a` and `b`.
  Future<PackageGraph> bootPackageWithDependency({
    required String depDartdocOptions,
    required String libraryContent,
    String? dartdocOptions,
    List<String> additionalArguments = const [],
  }) {
    return bootPackageFromFiles(additionalArguments: additionalArguments, [
      d.file('lib/victim.dart', libraryContent),
      if (dartdocOptions != null)
        d.file('dartdoc_options.yaml', dartdocOptions),
      d.dir(
        ResourceProviderExtension(resourceProvider)
            .convertPath('vendor/other_dep'),
        [
          d.file('pubspec.yaml', '''
name: other_dep
version: 0.0.1
'''),
          d.file('dartdoc_options.yaml', depDartdocOptions),
          d.dir('lib', [
            d.file('other.dart', '''
class OtherType {
  void otherMethod() {}
}

enum OtherEnum { a, b }
'''),
          ]),
        ],
      ),
    ]);
  }

  Matcher hasInvalidUrlWarning(PackageGraph graph, String messageFragment) =>
      predicate(
        (_) => graph.packageWarningCounter.hasWarning(
          graph.defaultPackage,
          PackageWarning.invalidUrl,
          messageFragment,
        ),
        "has an 'invalid-url' warning containing '$messageFragment'",
      );
}

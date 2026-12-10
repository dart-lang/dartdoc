// Copyright (c) 2023, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

import 'package:dartdoc/src/model/kind.dart';
import 'package:dartdoc/src/search.dart';
import 'package:test/test.dart';

void main() {
  group('HighlightMatchesTest', () {
    test('test_wrapsMatches', () {
      expect(highlightMatches('FooBarBaz', 'bar'),
          "Foo<strong class='tt-highlight'>Bar</strong>Baz");
    });

    test('test_wrapsEveryMatch', () {
      expect(highlightMatches('ab.ab', 'ab'),
          "<strong class='tt-highlight'>ab</strong>.<strong class='tt-highlight'>ab</strong>");
    });

    test('test_escapesText', () {
      expect(highlightMatches('List<int>', 'x'), 'List&lt;int&gt;');
      expect(highlightMatches('a & b', 'x'), 'a &amp; b');
    });

    test('test_escapesMatchedText', () {
      expect(highlightMatches('<img src=x onerror=alert(1)>', 'img'),
          "&lt;<strong class='tt-highlight'>img</strong> src=x onerror=alert(1)&gt;");
    });

    test('test_matchesQueryLiterally', () {
      // `.`, `(`, `[` and `+` are regular expression metacharacters; the last two
      // are also how Dart operators are searched for.
      expect(highlightMatches('a.b', '.'),
          "a<strong class='tt-highlight'>.</strong>b");
      expect(highlightMatches('f(x)', '('),
          "f<strong class='tt-highlight'>(</strong>x)");
      expect(highlightMatches('operator []=', '[]'),
          "operator <strong class='tt-highlight'>[]</strong>=");
      expect(highlightMatches('operator +', '+'),
          "operator <strong class='tt-highlight'>+</strong>");
    });

    test('test_emptyQuery', () {
      expect(highlightMatches('List<int>', ''), 'List&lt;int&gt;');
    });
  });

  group('SearchTest', () {
    List<Map<String, Object?>> toJson(List<Map<String, Object?>> list) {
      for (var item in list) {
        item['name'] ??= (item['qualifiedName']! as String).split('.').last;
        item['href'] ??= 'UNUSED';
        item['packageRank'] ??= 1;
        item['desc'] ??= 'UNUSED.';
        item['overriddenDepth'] ??= 0;
      }
      return list;
    }

    List<Map<String, Object?>> searchIndex() => toJson([
          {'qualifiedName': 'foo', 'kind': Kind.library.index},
          {'qualifiedName': 'foo.Foo', 'kind': Kind.class_.index},
          {'qualifiedName': 'foo.Bar', 'kind': Kind.class_.index},
          {'qualifiedName': 'foo.Bart', 'kind': Kind.class_.index},
          {'qualifiedName': 'foo.HelloFoo', 'kind': Kind.class_.index},
          {'qualifiedName': 'bar.Bar.foo', 'kind': Kind.method.index},
          {'qualifiedName': 'foo.Foo.method', 'kind': Kind.method.index},
          {
            'qualifiedName': 'foo.Bar.method',
            'kind': Kind.method.index,
            'overriddenDepth': 1,
          },
          {
            'qualifiedName': 'foo.Baz.method',
            'kind': Kind.method.index,
            'overriddenDepth': 2,
          },
          {
            'qualifiedName': 'FOO',
            'kind': Kind.library.index,
            'packageRank': 0,
          },
          {
            'qualifiedName': 'foo.FOO',
            'kind': Kind.class_.index,
            'packageRank': 0,
          },
        ]);

    List<String> matchNames(String query) {
      final indexList = searchIndex().map(IndexItem.fromMap).toList();
      final index = Index(indexList);
      return index.find(query).map((e) => e.qualifiedName).toList();
    }

    test('test_doesNotMatchOnlyOneCharacter', () {
      expect(
        matchNames('f'),
        isEmpty,
      );
    });

    test('test_excludesNotMatches', () {
      expect(
        matchNames('bar'),
        allOf(
          isNot(contains(['foo'])),
          isNot(contains(['foo.Foo'])),
        ),
      );
    });

    test('test_matchesAgainstLowercaseMatch', () {
      expect(
        matchNames('foo.foo'),
        contains('foo.Foo'),
      );
    });

    test('test_matchesAgainstLowercaseQuery', () {
      expect(
        matchNames('FOO'),
        contains('foo'),
      );
    });

    test('test_matchesPrefixBeforeContains', () {
      expect(
        matchNames('Fo'),
        containsAllInOrder(['foo.Foo', 'foo.HelloFoo']),
      );
    });

    test('test_matchesQualifiedName', () {
      expect(
        matchNames('foo.bar'),
        contains('foo.Bar'),
      );
    });

    test('test_prefersExactMatch', () {
      expect(
        matchNames('Bar'),
        containsAllInOrder(['foo.Bar', 'foo.Bart']),
      );
    });

    test('test_prefersHigherPackages', () {
      expect(
        matchNames('foo'),
        containsAllInOrder(['foo.FOO', 'FOO', 'foo.Foo', 'foo']),
      );
    });

    test('test_prefersNonOverrides', () {
      expect(
        matchNames('method'),
        containsAllInOrder(
          ['foo.Foo.method', 'foo.Bar.method', 'foo.Baz.method'],
        ),
      );
    });

    test('test_prefersLibraryScoped', () {
      expect(
        matchNames('foo'),
        containsAllInOrder(['foo.Foo', 'bar.Bar.foo', 'foo']),
      );
    });
  });
}

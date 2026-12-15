// Copyright (c) 2023, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

import 'package:dartdoc/src/model/kind.dart';
import 'package:dartdoc/src/search.dart';
import 'package:test/test.dart';

void main() {
  group('QueryMatcherTest', () {
    test('test_splitsMatches', () {
      expect(
        QueryMatcher('bar').split('FooBarBaz'),
        [
          (text: 'Foo', isMatch: false),
          (text: 'Bar', isMatch: true),
          (text: 'Baz', isMatch: false),
        ],
      );
    });

    test('test_splitsEveryMatch', () {
      expect(
        QueryMatcher('ab').split('ab.ab'),
        [
          (text: 'ab', isMatch: true),
          (text: '.', isMatch: false),
          (text: 'ab', isMatch: true),
        ],
      );
    });

    test('test_adjacentMatches', () {
      expect(
        QueryMatcher('ab').split('abab'),
        [
          (text: 'ab', isMatch: true),
          (text: 'ab', isMatch: true),
        ],
      );
    });

    test('test_noMatch', () {
      final matcher = QueryMatcher('x');
      expect(
        matcher.split('List<int>'),
        [(text: 'List<int>', isMatch: false)],
      );
      expect(
        matcher.split('a & b'),
        [(text: 'a & b', isMatch: false)],
      );
    });

    test('test_preservesHtmlCharacters', () {
      expect(
        QueryMatcher('img').split('<img src=x onerror=alert(1)>'),
        [
          (text: '<', isMatch: false),
          (text: 'img', isMatch: true),
          (text: ' src=x onerror=alert(1)>', isMatch: false),
        ],
      );
    });

    test('test_matchesQueryLiterally', () {
      // `.`, `(`, `[` and `+` are regular expression metacharacters; the last two
      // are also how Dart operators are searched for.
      expect(
        QueryMatcher('.').split('a.b'),
        [
          (text: 'a', isMatch: false),
          (text: '.', isMatch: true),
          (text: 'b', isMatch: false),
        ],
      );
      expect(
        QueryMatcher('(').split('f(x)'),
        [
          (text: 'f', isMatch: false),
          (text: '(', isMatch: true),
          (text: 'x)', isMatch: false),
        ],
      );
      expect(
        QueryMatcher('[]').split('operator []='),
        [
          (text: 'operator ', isMatch: false),
          (text: '[]', isMatch: true),
          (text: '=', isMatch: false),
        ],
      );
      expect(
        QueryMatcher('+').split('operator +'),
        [
          (text: 'operator ', isMatch: false),
          (text: '+', isMatch: true),
        ],
      );
    });

    test('test_emptyQuery', () {
      expect(
        QueryMatcher('').split('List<int>'),
        [(text: 'List<int>', isMatch: false)],
      );
    });

    test('test_emptyText', () {
      expect(QueryMatcher('foo').split(''), isEmpty);
      expect(QueryMatcher('').split(''), isEmpty);
    });

    test('test_reusableAcrossInputs', () {
      final matcher = QueryMatcher('foo');
      expect(
        matcher.split('fooBar'),
        [
          (text: 'foo', isMatch: true),
          (text: 'Bar', isMatch: false),
        ],
      );
      expect(
        matcher.split('bazFOO'),
        [
          (text: 'baz', isMatch: false),
          (text: 'FOO', isMatch: true),
        ],
      );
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

    final searchIndex = toJson([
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
    final index = Index(searchIndex.map(IndexItem.fromMap).toList());

    List<String> matchNames(String query) =>
        index.find(query).map((e) => e.qualifiedName).toList();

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

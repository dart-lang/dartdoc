// Copyright (c) 2026, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

import 'package:dartdoc/src/markdown_processor.dart';
import 'package:test/test.dart';

import 'dartdoc_test_base.dart';
import 'src/test_descriptor_utils.dart' as d;
import 'src/utils.dart';

void main() {
  // Tests that a doc comment reference to a member links to the page where the
  // member is documented, also when the member is declared in a class that has
  // no page.
  group('DocumentedMemberTest', () {
    late DartdocTestBase testBase;

    setUp(() async {
      testBase = DartdocTestBase(libraryName: 'documented');
      await testBase.setUp();
    });

    test('test_declaredInPublicClass_linksToDeclaration', () async {
      var library = await testBase.bootPackageWithLibrary('''
class Base {
  /// The builder.
  int get itemBuilder => 0;
}

class Public extends Base {}

/// See [Public.itemBuilder].
class User {}
''');
      var user = library.classes.named('User');
      var result = getMatchingLinkElement('Public.itemBuilder', user);
      // The declaring class has a page; the member is documented there for
      // every class that inherits it.
      expect(result.referable?.href, contains('Base/itemBuilder.html'));
    });

    test('test_declaredInPublicClass_qualifierIsMixin', () async {
      var library = await testBase.bootPackageWithLibrary('''
class Base {
  void helper() {}
}

mixin M on Base {}

/// See [M.helper].
class User {}
''');
      var user = library.classes.named('User');
      // A mixin's inherited members are documented like a class's.
      var result = getMatchingLinkElement('M.helper', user);
      expect(result.referable?.href, contains('Base/helper.html'));
    });

    test('test_declaredInPrivateClass_linksToNamedClass', () async {
      var library = await testBase.bootPackageWithLibrary('''
abstract class _Base {
  /// The builder.
  int get itemBuilder => 0;

  /// Marks.
  void markNeedsClip() {}
}

class Public extends _Base {}

class Other extends _Base {}

/// See [Public.itemBuilder], [Other.itemBuilder] and [Other.markNeedsClip].
class User {}
''');
      var user = library.classes.named('User');
      // The declaring class has no page. The members are documented on the
      // public classes that inherit them; the class named in the reference
      // decides which.
      expect(
        getMatchingLinkElement('Public.itemBuilder', user).referable?.href,
        contains('Public/itemBuilder.html'),
      );
      expect(
        getMatchingLinkElement('Other.itemBuilder', user).referable?.href,
        contains('Other/itemBuilder.html'),
      );
      expect(
        getMatchingLinkElement('Other.markNeedsClip', user).referable?.href,
        contains('Other/markNeedsClip.html'),
      );
    });

    test('test_declaredInPrivateClass_field', () async {
      var library = await testBase.bootPackageWithLibrary('''
abstract class _Base {
  /// The count.
  final int count = 0;
}

class Public extends _Base {}

/// See [Public.count].
class User {}
''');
      var user = library.classes.named('User');
      var result = getMatchingLinkElement('Public.count', user);
      expect(result.referable?.href, contains('Public/count.html'));
    });

    test('test_declaredInPrivateClass_getter', () async {
      // The example of https://github.com/dart-lang/sdk/issues/65173.
      var library = await testBase.bootPackageWithLibrary('''
class _Base {
  /// The m.
  int get m => 0;
}

class Public extends _Base {}

/// See [Public.m].
class User {}
''');
      var user = library.classes.named('User');
      var result = getMatchingLinkElement('Public.m', user);
      expect(result.referable?.href, contains('Public/m.html'));
    });

    test('test_declaredInPrivateClass_setter', () async {
      var library = await testBase.bootPackageWithLibrary('''
class _Base {
  set s(int value) {}
}

class Public extends _Base {}

/// See [Public.s].
class User {}
''');
      var user = library.classes.named('User');
      var result = getMatchingLinkElement('Public.s', user);
      expect(result.referable?.href, contains('Public/s.html'));
    });

    test('test_declaredInPrivateClass_qualifierIsTypedef', () async {
      var library = await testBase.bootPackageWithLibrary('''
abstract class _Base {
  void helper() {}
}

class Public extends _Base {}

class Other extends _Base {}

typedef Alias = Other;

/// See [Alias.helper].
class User {}
''');
      var user = library.classes.named('User');
      // The alias stands for `Other`, so the link goes to `Other`'s page and
      // not to another class that inherits the same declaration.
      var result = getMatchingLinkElement('Alias.helper', user);
      expect(result.referable?.href, contains('Other/helper.html'));
    });

    test('test_declaredInPrivateClass_qualifierIsSubclass', () async {
      var library = await testBase.bootPackageWithLibrary('''
abstract class _Base {
  void helper() {}
}

class Public extends _Base {}

class Sub extends Public {}

/// See [Sub.helper].
class User {}
''');
      var user = library.classes.named('User');
      // `helper` is documented on `Public`, the documented class nearest to
      // its declaration; `Sub` only inherits it.
      var result = getMatchingLinkElement('Sub.helper', user);
      expect(result.referable?.href, contains('Public/helper.html'));
    });

    test('test_declaredInPrivateClass_qualifierIsPrivateSubclass', () async {
      var library = await testBase.bootPackageWithLibrary('''
abstract class _Base {
  void helper() {}
}

class Public extends _Base {}

class _Sub extends Public {}

/// See [_Sub.helper].
class User {}
''');
      var user = library.classes.named('User');
      // `_Sub` has no page either. For `_Sub`, as for any subclass of
      // `Public`, `helper` is documented on `Public`.
      var result = getMatchingLinkElement('_Sub.helper', user);
      expect(result.referable?.href, contains('Public/helper.html'));
    });

    test('test_declaredInPrivateMixin', () async {
      var library = await testBase.bootPackageWithLibrary('''
mixin _M {
  void helper() {}
}

class Public with _M {}

/// See [Public.helper].
class User {}
''');
      var user = library.classes.named('User');
      var result = getMatchingLinkElement('Public.helper', user);
      expect(result.referable?.href, contains('Public/helper.html'));
    });

    test('test_declaredInPrivateClass_qualifierIsMixin', () async {
      var library = await testBase.bootPackageWithLibrary('''
abstract class _Base {
  void helper() {}
}

mixin M on _Base {}

/// See [M.helper].
class User {}
''');
      var user = library.classes.named('User');
      // The reference goes through a mixin, which documents the members of
      // its superclass constraint itself.
      var result = getMatchingLinkElement('M.helper', user);
      expect(result.referable?.href, contains('M/helper.html'));
    });

    test('test_declaredInPrivateClass_unqualified', () async {
      var library = await testBase.bootPackageWithLibrary('''
abstract class _Base {
  void helper() {}
}

class Public extends _Base {
  /// Calls [helper].
  void m() {}
}
''');
      var m = library.classes.named('Public').instanceMethods.named('m');
      // The link goes to the class whose documentation has the reference.
      var result = getMatchingLinkElement('helper', m);
      expect(result.referable?.href, contains('Public/helper.html'));
    });

    test('test_declaredInPrivateClass_unqualified_onClass', () async {
      var library = await testBase.bootPackageWithLibrary('''
abstract class _Base {
  void helper() {}
}

/// Has [helper].
class Public extends _Base {}
''');
      var public = library.classes.named('Public');
      var result = getMatchingLinkElement('helper', public);
      expect(result.referable?.href, contains('Public/helper.html'));
    });

    test('test_declaredInPrivateClass_inheritedDocumentation', () async {
      var library = await testBase.bootPackageWithLibrary('''
abstract class _Base {
  /// Calls [helper].
  void m() {}

  void helper() {}
}

class Public extends _Base {}
''');
      var publicM = library.classes.named('Public').instanceMethods.named('m');
      // The comment is written in `_Base`, so the analyzer looked `helper` up
      // in `_Base`, which has no page. Linking such a reference on the class
      // that shows the comment is not handled here; see
      // https://github.com/dart-lang/dartdoc/issues/4283.
      expect(getMatchingLinkElement('helper', publicM).referable?.href, isNull);
    });

    test('test_declaredInPrivateClass_overriddenByNamedClass', () async {
      var library = await testBase.bootPackageWithLibrary('''
abstract class _Hooks {
  void addCallback() {}

  void removeCallback() {}
}

class Dispatcher extends _Hooks {
  @override
  void removeCallback() {}
}

/// See [Dispatcher.removeCallback].
class User {}
''');
      var user = library.classes.named('User');
      var result = getMatchingLinkElement('Dispatcher.removeCallback', user);
      expect(
        result.referable?.href,
        contains('Dispatcher/removeCallback.html'),
      );
    });

    test('test_declaredInPrivateClass_macroText', () async {
      var library = await testBase.bootPackageWithLibrary('''
abstract class _Base {
  void helper() {}
}

class Public extends _Base {
  /// {@template t}
  /// Calls [helper], like [Other.helper].
  /// {@endtemplate}
  void m() {}

  /// {@macro t}
  void n() {}
}

class Other extends _Base {}
''');
      var n = library.classes.named('Public').instanceMethods.named('n');
      // The analyzer does not see the references in the text that the macro
      // inserts; dartdoc's own lookup finds the members as inherited by the
      // class whose documentation shows the text, or by the named class.
      expect(
        getMatchingLinkElement('helper', n).referable?.href,
        contains('Public/helper.html'),
      );
      expect(
        getMatchingLinkElement('Other.helper', n).referable?.href,
        contains('Other/helper.html'),
      );
    });

    test('test_declaredInPrivateClass_notDocumented_noLink', () async {
      var library = await testBase.bootPackageWithLibrary('''
abstract class _Base {
  /// @nodoc
  void helper() {}
}

class Public extends _Base {}

/// See [Public.helper].
class User {}
''');
      var public = library.classes.named('Public');
      var helper = public.instanceMethods.named('helper');
      // `helper` is hidden, so no page documents it, also not for `Public`.
      expect(helper.documentedOn(public), isNull);
      var user = library.classes.named('User');
      var result = getMatchingLinkElement('Public.helper', user);
      expect(result.referable?.href, isNull);
    });

    test('test_declaredInPrivateClass_noDocumentedClass_noLink', () async {
      var library = await testBase.bootPackageWithLibrary('''
abstract class _Base {
  void helper() {}
}

/// Not a subclass; see [_Base.helper].
class User {}
''');
      var user = library.classes.named('User');
      var result = getMatchingLinkElement('_Base.helper', user);
      // Nothing with a page has this member.
      expect(result.referable?.href, isNull);
    });

    test('test_extensionMemberInUndocumentedLibrary_noLink', () async {
      var library = await testBase.bootPackageWithLibrary(
        '''
import 'src/ext.dart';

class Public {
  /// The class's own helper.
  void helper() {}

  /// See [Ext.helper].
  void m() {}
}
''',
        extraFiles: [
          d.dir('lib', [
            d.dir('src', [
              d.file('ext.dart', '''
import '../library.dart';

extension Ext on Public {
  void helper() {}
}
'''),
            ]),
          ]),
        ],
      );
      var m = library.classes.named('Public').instanceMethods.named('m');
      var result = getMatchingLinkElement('Ext.helper', m);
      // `Ext` has no page; the reference must not be redirected to the class's
      // own member of the same name.
      expect(result.referable?.href, isNull);
    });
  });
}

// Copyright (c) 2014, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @docImport 'generator_backend.dart';
library;

import 'package:dartdoc/src/model/kind.dart';
import 'package:dartdoc/src/model/model.dart';
import 'package:dartdoc/src/utils.dart';

typedef ContainerSidebar = String Function(
    Container, TemplateDataWithContainer);
typedef LibrarySidebar = String Function(Library, TemplateDataWithLibrary);

/// Shared options for [TemplateData] classes, which can be referenced across
/// template files.
abstract class TemplateOptions {
  String? get relCanonicalPrefix;
  String get toolVersion;
  bool get useBaseHref;
  String get customHeaderContent;
  String get customFooterContent;
  String get customInnerFooterText;
}

abstract class TemplateDataBase {
  final PackageGraph _packageGraph;
  final TemplateOptions htmlOptions;

  TemplateDataBase(this.htmlOptions, this._packageGraph);

  String get title;

  String get layoutTitle;

  String get metaDescription;

  String get version => htmlOptions.toolVersion;

  String? get relCanonicalPrefix => htmlOptions.relCanonicalPrefix;

  bool get useBaseHref => htmlOptions.useBaseHref;

  String get customHeader => htmlOptions.customHeaderContent;

  String get customFooter => htmlOptions.customFooterContent;

  String get customInnerFooter => htmlOptions.customInnerFooterText;

  List<Package> get localPackages => _packageGraph.localPackages;

  Package get defaultPackage => _packageGraph.defaultPackage;

  bool get hasFooterVersion => _packageGraph.hasFooterVersion;

  bool get includeVersion => false;

  List<Documentable> get navLinks;
  List<Container> get navLinksWithGenerics => const [];
  Documentable? get parent {
    if (navLinksWithGenerics.isEmpty) {
      return navLinks.isNotEmpty ? navLinks.last : null;
    }
    return navLinksWithGenerics.last;
  }

  bool get isParentExtension => parent is Extension;

  Extension get parentAsExtension => parent as Extension;

  bool get hasHomepage => false;

  String? get homepage => null;

  /// The [Documentable] being documented.
  Documentable get self;

  /// When not using the HTML 'base' tag (default behavior), this represents the
  /// path from this page back to the HTML base.
  ///
  /// See [GeneratorBackend.write] for how this text is used in generating
  /// link URLs.
  String get htmlBase;

  /// [self.href] without [htmlBasePlaceholder], escaped for a double-quoted
  /// HTML attribute while keeping `/` unescaped.
  String get bareHref => htmlAttributeEscape
      .convert((self.href ?? '').replaceAll(htmlBasePlaceholder, ''));

  /// [self.href] escaped for a double-quoted HTML attribute while keeping `/`
  /// unescaped.
  String get escapedHref => htmlAttributeEscape.convert(self.href ?? '');
}

/// Implementation for template data which is rendered one directory down from
/// the HTML base.
mixin OneDirectoryDown<T extends Documentable> on TemplateData<T> {
  @override
  String get htmlBase => '../';
}

/// Implementation for template data which is rendered two directories down from
/// the HTML base.
mixin TwoDirectoriesDown<T extends Documentable> on TemplateData<T> {
  @override
  String get htmlBase => '../../';
}

/// A grab bag of data for a template that an element of type [T] can be
/// rendered into.
abstract class TemplateData<T extends Documentable> extends TemplateDataBase {
  TemplateData(super.htmlOptions, super.packageGraph);

  @override
  T get self;

  String? get aboveSidebarPath => self.aboveSidebarPath;

  String? get belowSidebarPath => self.belowSidebarPath;

  String _layoutTitle(
    String name, {
    String? kind,
    bool isDeprecated = false,
  }) {
    var kindText = kind == null ? '' : ' $kind';
    if (isDeprecated) {
      return '<span class="deprecated">$name</span>$kindText';
    } else {
      return '$name$kindText';
    }
  }

  String _deprecatedTitle(String baseTitle, {required bool isDeprecated}) =>
      isDeprecated
          ? baseTitle.replaceFirst(' - ', ' (deprecated) - ')
          : baseTitle;

  String _deprecatedMetaDescription(
    String baseDescription, {
    required ModelElement element,
    required Library library,
  }) {
    if (!element.isDeprecated && !library.isDeprecated) {
      return baseDescription;
    }
    var message = element.deprecationMessage ?? library.deprecationMessage;
    if (message == null) {
      return 'Deprecated. $baseDescription';
    }
    var separator =
        message.endsWith('.') || message.endsWith('!') || message.endsWith('?')
            ? ' '
            : '. ';
    return 'Deprecated. $message$separator$baseDescription';
  }
}

/// A [TemplateData] which contains a library, for rendering the
/// sidebar-for-library.
abstract class TemplateDataWithLibrary<T extends Documentable>
    implements TemplateData<T> {
  Library get library;
}

/// A [TemplateData] which contains a container, for rendering the
/// sidebar-for-container.
abstract class TemplateDataWithContainer<T extends Documentable>
    implements TemplateData<T> {
  Container get container;
}

class PackageTemplateData extends TemplateData<Package> {
  final Package package;
  PackageTemplateData(super.htmlOptions, super.packageGraph, this.package);

  @override
  bool get includeVersion => true;
  @override
  List<Documentable> get navLinks => const [];
  @override
  String get title => '${package.name} - Dart API docs';
  @override
  Package get self => package;

  @override
  String get layoutTitle => _layoutTitle(
        package.name,
        kind: package.kind.toString(),
      );

  @override
  String get metaDescription =>
      '${package.name} API docs, for the Dart programming language.';

  @override
  bool get hasHomepage => package.hasHomepage;
  @override
  String get homepage => package.homepage;

  /// Empty for packages because they are at the root ('htmlBase' is not
  /// needed).
  @override
  String get htmlBase => '';

  @override
  String get bareHref => '';
}

class PackageTemplateDataForSearch extends PackageTemplateData {
  PackageTemplateDataForSearch(
      super.htmlOptions, super.packageGraph, super.package);

  @override
  List<Documentable> get navLinks => [defaultPackage];

  @override
  String get htmlBase => './';

  @override
  String get layoutTitle => 'Search';

  @override
  bool get hasHomepage => false;

  @override
  String? get relCanonicalPrefix => null;
}

class PackageTemplateDataForError extends PackageTemplateData {
  PackageTemplateDataForError(
      super.htmlOptions, super.packageGraph, super.package);

  @override
  String? get relCanonicalPrefix => null;
}

class CategoryTemplateData extends TemplateData<Category>
    with OneDirectoryDown {
  final Category category;

  CategoryTemplateData(super.htmlOptions, super.packageGraph, this.category);

  @override
  String get title => '${category.name} ${category.kind} - Dart API';

  @override
  String get layoutTitle => _layoutTitle(
        category.name,
        kind: category.kind.toString(),
      );

  @override
  String get metaDescription =>
      '${category.name} ${category.kind} docs, for the Dart programming language.';

  @override
  List<Documentable> get navLinks => [category.package];

  @override
  Category get self => category;
}

class LibraryTemplateData extends TemplateData<Library>
    with OneDirectoryDown
    implements TemplateDataWithLibrary<Library> {
  @override
  final Library library;

  LibraryTemplateData(super.htmlOptions, super.packageGraph, this.library);

  @override
  String get title => _deprecatedTitle(
        '${library.name} library - Dart API',
        isDeprecated: library.isDeprecated,
      );
  @override
  String get metaDescription => _deprecatedMetaDescription(
        '${library.name} library API docs, for the Dart programming language.',
        element: library,
        library: library,
      );
  @override
  List<Documentable> get navLinks => [_packageGraph.defaultPackage];

  @override
  String get layoutTitle => _layoutTitle(
        library.breadcrumbName,
        isDeprecated: library.isDeprecated,
      );

  @override
  Library get self => library;
}

/// Template data for Mixin declarations.
class MixinTemplateData extends InheritingContainerTemplateData<Mixin> {
  MixinTemplateData(
    super.htmlOptions,
    super.packageGraph,
    super.library,
    super.mixin,
  );

  Mixin get mixin => clazz;

  @override
  Mixin get self => mixin;
}

/// Template data for Dart classes.
class ClassTemplateData extends InheritingContainerTemplateData<Class> {
  ClassTemplateData(
    super.htmlOptions,
    super.packageGraph,
    super.library,
    super.clazz,
  );

  @override
  // Mustachio generation requires this unnecessary override. Likely a bug or
  // serious missing feature in Mustachio.
  // ignore: unnecessary_overrides
  Class get clazz => super.clazz;
}

/// Base template data class for [Class], [Enum], and [Mixin].
abstract class InheritingContainerTemplateData<T extends InheritingContainer>
    extends TemplateData<T>
    with OneDirectoryDown
    implements TemplateDataWithLibrary<T>, TemplateDataWithContainer<T> {
  final T clazz;
  @override
  final Library library;

  InheritingContainerTemplateData(
    super.htmlOptions,
    super.packageGraph,
    this.library,
    this.clazz,
  );

  @override
  Container get container => clazz;

  @override
  T get self => clazz;

  @override
  String get title => _deprecatedTitle(
        '${clazz.name} ${clazz.kind} - ${library.name} library - Dart API',
        isDeprecated: clazz.isDeprecated || library.isDeprecated,
      );
  @override
  String get metaDescription => _deprecatedMetaDescription(
        'API docs for the ${clazz.name} ${clazz.kind} from the '
        '${library.name} library, for the Dart programming language.',
        element: clazz,
        library: library,
      );

  @override
  String get layoutTitle => _layoutTitle(
        clazz.nameWithLinkedGenerics,
        kind: clazz.fullkind,
        isDeprecated: clazz.isDeprecated,
      );

  @override
  List<Documentable> get navLinks => [_packageGraph.defaultPackage, library];
}

/// Base template data class for [Extension].
class ExtensionTemplateData<T extends Extension> extends TemplateData<T>
    with OneDirectoryDown
    implements TemplateDataWithLibrary<T>, TemplateDataWithContainer<T> {
  final T extension;
  @override
  final Library library;

  ExtensionTemplateData(
    super.htmlOptions,
    super.packageGraph,
    this.library,
    this.extension,
  );

  @override
  Container get container => extension;

  @override
  T get self => extension;

  @override
  String get title => _deprecatedTitle(
        '${extension.name} ${extension.kind} - ${library.name} library - Dart API',
        isDeprecated: extension.isDeprecated || library.isDeprecated,
      );
  @override
  String get metaDescription => _deprecatedMetaDescription(
        'API docs for the ${extension.name} ${extension.kind} from the '
        '${library.name} library, for the Dart programming language.',
        element: extension,
        library: library,
      );

  @override
  String get layoutTitle => _layoutTitle(
        extension.name, kind: extension.kind.toString(),
        // TODO(srawlins): Why can't an extension be deprecated?
        isDeprecated: false,
      );

  @override
  List<Documentable> get navLinks => [_packageGraph.defaultPackage, library];
}

final class ExtensionTypeTemplateData<T extends ExtensionType>
    extends TemplateData<T>
    with OneDirectoryDown
    implements TemplateDataWithLibrary<T>, TemplateDataWithContainer<T> {
  final T extensionType;
  @override
  final Library library;

  ExtensionTypeTemplateData(
    super.htmlOptions,
    super.packageGraph,
    this.library,
    this.extensionType,
  );

  @override
  Container get container => extensionType;

  @override
  T get self => extensionType;

  @override
  String get title => _deprecatedTitle(
        '${extensionType.name} ${extensionType.kind} - ${library.name} library -'
        ' Dart API',
        isDeprecated: extensionType.isDeprecated || library.isDeprecated,
      );
  @override
  String get metaDescription => _deprecatedMetaDescription(
        'API docs for the ${extensionType.name} ${extensionType.kind} from the '
        '${library.name} library, for the Dart programming language.',
        element: extensionType,
        library: library,
      );

  @override
  String get layoutTitle => _layoutTitle(
        extensionType.name,
        kind: extensionType.kind.toString(),
        // TODO(srawlins): Use real deprecation here.
        isDeprecated: false,
      );

  @override
  List<Documentable> get navLinks => [_packageGraph.defaultPackage, library];
}

class ConstructorTemplateData extends TemplateData<Constructor>
    with TwoDirectoriesDown
    implements
        TemplateDataWithLibrary<Constructor>,
        TemplateDataWithContainer<Constructor> {
  @override
  final Library library;
  final Constructable constructable;
  final Constructor constructor;

  ConstructorTemplateData(
    super.htmlOptions,
    super.packageGraph,
    this.library,
    this.constructable,
    this.constructor,
  );

  @override
  Container get container => constructable;
  @override
  Constructor get self => constructor;

  @override
  String get layoutTitle => _layoutTitle(
        constructor.name,
        kind: constructor.fullKind,
        isDeprecated: constructor.isDeprecated,
      );

  @override
  List<Documentable> get navLinks => [_packageGraph.defaultPackage, library];
  @override
  List<Container> get navLinksWithGenerics => [constructable];
  @override
  String get title => _deprecatedTitle(
        '${constructor.name} constructor - ${constructable.name} - '
        '${library.name} library - Dart API',
        isDeprecated: constructor.isDeprecated || library.isDeprecated,
      );
  @override
  String get metaDescription => _deprecatedMetaDescription(
        'API docs for the ${constructor.name} constructor from $constructable '
        'from the ${library.name} library, for the Dart programming language.',
        element: constructor,
        library: library,
      );
}

class EnumTemplateData extends InheritingContainerTemplateData<Enum> {
  EnumTemplateData(
    super.htmlOptions,
    super.packageGraph,
    super.library,
    super.eNum,
  );

  Enum get eNum => clazz;
  @override
  Enum get self => eNum;
}

class FunctionTemplateData extends TemplateData<ModelFunction>
    with OneDirectoryDown
    implements TemplateDataWithLibrary<ModelFunction> {
  final ModelFunction function;
  @override
  final Library library;

  FunctionTemplateData(
    super.htmlOptions,
    super.packageGraph,
    this.library,
    this.function,
  );

  @override
  ModelFunction get self => function;

  @override
  String get title => _deprecatedTitle(
        '${function.name} function - ${library.name} library - Dart API',
        isDeprecated: function.isDeprecated || library.isDeprecated,
      );

  @override
  String get layoutTitle => _layoutTitle(
        function.nameWithGenerics,
        kind: Kind.function.toString(),
        isDeprecated: function.isDeprecated,
      );

  @override
  String get metaDescription => _deprecatedMetaDescription(
        'API docs for the ${function.name} function from the '
        '${library.name} library, for the Dart programming language.',
        element: function,
        library: library,
      );
  @override
  List<Documentable> get navLinks => [_packageGraph.defaultPackage, library];
}

class MethodTemplateData extends TemplateData<Method>
    with TwoDirectoriesDown
    implements
        TemplateDataWithLibrary<Method>,
        TemplateDataWithContainer<Method> {
  @override
  final Library library;
  final Method method;
  @override
  final Container container;

  MethodTemplateData(
    super.htmlOptions,
    super.packageGraph,
    this.library,
    this.container,
    this.method,
  );

  @override
  Method get self => method;

  @override
  String get title => _deprecatedTitle(
        '${method.name} method - ${container.name} ${container.kind} - '
        '${library.name} library - Dart API',
        isDeprecated: method.isDeprecated || library.isDeprecated,
      );

  @override
  String get layoutTitle => _layoutTitle(
        method.nameWithGenerics,
        kind: method.fullkind,
        isDeprecated: method.isDeprecated,
      );

  @override
  String get metaDescription => _deprecatedMetaDescription(
        'API docs for the ${method.name} method from the ${container.name} '
        '${container.kind}, for the Dart programming language.',
        element: method,
        library: library,
      );
  @override
  List<Documentable> get navLinks => [_packageGraph.defaultPackage, library];
  @override
  List<Container> get navLinksWithGenerics => [container];
}

class PropertyTemplateData extends TemplateData<Field>
    with TwoDirectoriesDown
    implements
        TemplateDataWithLibrary<Field>,
        TemplateDataWithContainer<Field> {
  @override
  final Library library;
  @override
  final Container container;
  final Field property;

  PropertyTemplateData(
    super.htmlOptions,
    super.packageGraph,
    this.library,
    this.container,
    this.property,
  );

  @override
  Field get self => property;

  @override
  String get title => _deprecatedTitle(
        '${property.name} ${property.kind} - '
        '${container.name} ${container.kind} - '
        '${library.name} library - Dart API',
        isDeprecated: property.isDeprecated || library.isDeprecated,
      );

  @override
  String get layoutTitle => _layoutTitle(
        property.name,
        kind: property.fullkind,
        isDeprecated: property.isDeprecated,
      );

  @override
  String get metaDescription => _deprecatedMetaDescription(
        'API docs for the ${property.name} ${property.kind} from the '
        '${container.name} ${container.kind}, '
        'for the Dart programming language.',
        element: property,
        library: library,
      );
  @override
  List<Documentable> get navLinks => [_packageGraph.defaultPackage, library];
  @override
  List<Container> get navLinksWithGenerics => [container];
}

class TypedefTemplateData extends TemplateData<Typedef>
    with OneDirectoryDown
    implements TemplateDataWithLibrary<Typedef> {
  @override
  final Library library;
  final Typedef typeDef;

  TypedefTemplateData(
    super.htmlOptions,
    super.packageGraph,
    this.library,
    this.typeDef,
  );

  @override
  Typedef get self => typeDef;

  @override
  String get title => _deprecatedTitle(
        '${typeDef.name} typedef - ${library.name} library - Dart API',
        isDeprecated: typeDef.isDeprecated || library.isDeprecated,
      );

  @override
  String get layoutTitle => _layoutTitle(
        typeDef.nameWithGenerics,
        kind: Kind.typedef.toString(),
        isDeprecated: typeDef.isDeprecated,
      );

  @override
  String get metaDescription => _deprecatedMetaDescription(
        'API docs for the ${typeDef.name} typedef from the '
        '${library.name} library, for the Dart programming language.',
        element: typeDef,
        library: library,
      );
  @override
  List<Documentable> get navLinks => [_packageGraph.defaultPackage, library];
}

class TopLevelPropertyTemplateData extends TemplateData<TopLevelVariable>
    with OneDirectoryDown
    implements TemplateDataWithLibrary<TopLevelVariable> {
  @override
  final Library library;
  final TopLevelVariable property;

  TopLevelPropertyTemplateData(
    super.htmlOptions,
    super.packageGraph,
    this.library,
    this.property,
  );

  @override
  TopLevelVariable get self => property;

  @override
  String get title => _deprecatedTitle(
        '${property.name} $_type - ${library.name} library - Dart API',
        isDeprecated: property.isDeprecated || library.isDeprecated,
      );

  @override
  String get layoutTitle => _layoutTitle(
        property.name,
        kind: _type,
        isDeprecated: property.isDeprecated,
      );

  @override
  String get metaDescription => _deprecatedMetaDescription(
        'API docs for the ${property.name} $_type from the '
        '${library.name} library, for the Dart programming language.',
        element: property,
        library: library,
      );
  @override
  List<Documentable> get navLinks => [_packageGraph.defaultPackage, library];

  String get _type => property.isConst ? 'constant' : 'property';
}

// Copyright (c) 2023, the Dart project authors. Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

import 'package:analyzer/dart/element/element.dart';
import 'package:dartdoc/src/element_type.dart';
import 'package:dartdoc/src/model/kind.dart';
import 'package:dartdoc/src/model/model.dart';

class ExtensionType extends InheritingContainer with Constructable {
  @override
  final ExtensionTypeElement element;

  late final ElementType representationType = getTypeFor(
    element.representation.type,
    library,
  );

  ExtensionType(this.element, super.library, super.packageGraph);

  @override
  Library get enclosingElement => library;

  @override
  Kind get kind => Kind.extensionType;

  @override
  bool get isAbstract => false;

  @override
  bool get isBase => false;

  @override
  bool get isImplementableInterface => false;

  @override
  bool get isMixinClass => false;

  @override
  bool get isSealed => false;

  @override
  late final List<Field> declaredFields = element.fields
      .map((field) {
        ContainerAccessor? getter, setter;
        final fieldGetter = field.getter;
        if (fieldGetter != null) {
          getter = ContainerAccessor(fieldGetter, library, packageGraph, this);
        }
        final fieldSetter = field.setter;
        if (fieldSetter != null) {
          setter = ContainerAccessor(fieldSetter, library, packageGraph, this);
        }
        return getModelForPropertyInducingElement(
          field,
          library,
          getter: getter,
          setter: setter,
        ) as Field;
      })
      .toList(growable: false);

  @override
  late final List<ModelElement> allModelElements = [
    ...super.allModelElements,
    ...constructors,
  ];

  @override
  String get fileName => '$name-extension-type.html';

  @override
  String get sidebarPath =>
      '${canonicalLibraryOrThrow.dirName}/$name-extension-type-sidebar.html';

  Map<String, Referable>? _referenceChildren;
  @override
  Map<String, Referable> get referenceChildren {
    return _referenceChildren ??= {
      // A constructor of `representationType` is not a constructor of this type.
      for (var MapEntry(:key, :value)
          in representationType.referenceChildren.entries)
        if (value is! Constructor) key: value,
      // Override `representationType` entries with local items.
      ...super.referenceChildren,
    };
  }

  @override
  String get relationshipsClass => 'clazz-relationships';
}

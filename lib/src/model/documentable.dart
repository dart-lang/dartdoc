// Copyright (c) 2019, the Dart project authors. Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

import 'package:analyzer/file_system/file_system.dart';
import 'package:dartdoc/src/dartdoc_options.dart';
import 'package:dartdoc/src/io_utils.dart';
import 'package:dartdoc/src/model/kind.dart';
import 'package:dartdoc/src/warnings.dart';

import 'model.dart';

/// An interface that bridges the gap between [ModelElement]s, [Category]s, and
/// [Package]s, all of which have documentation, but in different forms.
abstract interface class Documentable with Referable {
  /// The documentation, stripped of its comment syntax, like `///` characters,
  /// and with all doc directives processed.
  ///
  /// Macro directives (`{@macro}`), templates, tools, etc. are all processed
  /// and stripped from this value.
  String? get documentation;

  String get documentationAsHtml;

  bool get hasDocumentation;

  /// Whether the displayed documentation is inherited from another element.
  bool get hasInheritedDocumentation;

  /// The elements from which the displayed documentation is inherited.
  ///
  /// Empty if [hasInheritedDocumentation] is `false`.
  List<ModelElement> get inheritedDocumentationFrom;

  @override
  PackageGraph get packageGraph;

  Package get package;

  bool get isDocumented;

  DartdocOptionContext get config;

  /// A human-friendly name for the kind of element this is.
  Kind get kind;

  /// The full path of the sidebar for elements "above" this element.
  ///
  /// A `null` value indicates no content is displayed in the "above" sidebar.
  String? get aboveSidebarPath;

  /// The full path of the sidebar for elements "below" this element.
  ///
  /// A `null` value indicates no content is displayed in the "below" sidebar.
  String? get belowSidebarPath;
}

/// For a given package, indicate with this enum whether it should be documented
/// [local]ly, whether we should treat the package as [missing] and any references
/// to it made canonical to this package, or [remote], indicating that
/// we can build hrefs to an external source.
enum DocumentLocation { local, missing, remote }

mixin MarkdownFileDocumentation implements Documentable, Warnable {
  DocumentLocation get documentedWhere;

  late final Documentation _documentation = Documentation.forElement(this);

  @override
  String get documentationAsHtml => _documentation.asHtml;

  @override
  String? get documentation {
    final docFile = documentationFile;
    return docFile == null
        ? null
        : packageGraph.resourceProvider.readAsMalformedAllowedStringSync(
            docFile,
          );
  }

  @override
  bool get hasDocumentation => documentation?.isNotEmpty == true;

  /// Documentation from a markdown file is never inherited.
  @override
  bool get hasInheritedDocumentation => false;

  @override
  List<ModelElement> get inheritedDocumentationFrom => const [];

  @override
  bool get isDocumented;

  String get oneLineDoc => _documentation.asOneLiner;

  File? get documentationFile;

  @override
  String get location => '(${documentationFile?.path})';
}

// Copyright (c) 2015, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// Utility code to convert Markdown comments to HTML.
library;

import 'dart:convert';

import 'package:analyzer/dart/element/element.dart';
import 'package:dartdoc/src/comment_references/model_comment_reference.dart';
import 'package:dartdoc/src/matching_link_result.dart';
import 'package:dartdoc/src/model/model.dart';
import 'package:dartdoc/src/model/prefix.dart';
import 'package:dartdoc/src/runtime_stats.dart';
import 'package:dartdoc/src/utils.dart';
import 'package:dartdoc/src/warnings.dart';
import 'package:markdown/markdown.dart' as md;
import 'package:meta/meta.dart';

final HtmlEscape _htmlEscape = const HtmlEscape(HtmlEscapeMode.element);

final List<md.InlineSyntax> _markdownSyntaxes = [
  _InlineCodeSyntax(),
  _AutolinkWithoutScheme(),
  md.InlineHtmlSyntax(),
  md.StrikethroughSyntax(),
  md.AutolinkExtensionSyntax(),
];

final List<md.BlockSyntax> _markdownBlockSyntaxes = [
  const md.AlertBlockSyntax(),
  const md.FencedCodeBlockSyntax(),
  const md.HeaderWithIdSyntax(),
  const md.SetextHeaderWithIdSyntax(),
  const md.TableSyntax(),
];

// Remove these schemas from the display text for hyperlinks.
final RegExp _hideSchemas = RegExp('^(http|https)://');

/// Returns false if [referable] is an unnamed [Constructor], or if it is
/// shadowing another type of element, or is a parameter of one of the above.
bool _rejectUnnamedAndShadowingConstructors(Referable? referable) {
  if (referable is Constructor) {
    if (referable.isUnnamedConstructor) return false;
    if (referable.enclosingElement.referenceChildren[referable.name
            .split('.')
            .last]
        is! Constructor) {
      return false;
    }
  }
  return true;
}

/// Returns false unless [referable] represents a callable object.
///
/// Allows constructors but does not require them.
bool _requireCallable(Referable? referable) =>
    referable is ModelElement && referable.isCallable;

MatchingLinkResult _getMatchingLinkElement(
  String referenceText,
  Warnable element,
) {
  var commentReference = ModelCommentReference(referenceText);

  var filter = commentReference.hasCallableHint
      // Trailing parens indicate we are looking for a callable.
      ? _requireCallable
      // Without hints, reject unnamed constructors and their parameters to
      // force resolution to the class.
      : _rejectUnnamedAndShadowingConstructors;

  var lookupResult = element.referenceBy(
    commentReference.referenceBy,
    filter: filter,
  );

  // TODO(zarah): `lookupResult` comes from dartdoc's own lookup, and only
  // `container` below comes from the analyzer. Use the analyzer for both; see
  // https://github.com/dart-lang/dartdoc/issues/4283.
  if (lookupResult is ContainerMember && element is ModelElement) {
    // A reference reaches a member through a container, such as the class `C`
    // in `[C.m]`. Link the page that documents the member for that container.
    // It is not always the page of the declaration: a member declared in a
    // class without a page, such as a private class, is documented on the
    // containers that inherit it.
    var container = _lookupContainerOf(commentReference, element);
    if (container != null) {
      lookupResult = lookupResult.documentedOn(container) ?? lookupResult;
    }
  }

  // TODO(jcollins-g): Consider prioritizing analyzer resolution before custom.
  return MatchingLinkResult(lookupResult);
}

/// The container in which the analyzer looked a member up when it resolved
/// [commentReference] in the documentation of [element]: a class, mixin,
/// enum, or extension type.
///
/// This is `C` for `[C.member]`, also when `C` inherits the member, or the
/// container that `C` aliases. For an unqualified `[member]` it is the
/// container in which the comment is written.
///
/// Returns `null` if the analyzer did not resolve the reference by member
/// lookup.
InheritingContainer? _lookupContainerOf(
  ModelCommentReference commentReference,
  ModelElement element,
) {
  var name = commentReference.referenceBy.join('.');
  var references = MarkdownDocument._commentDataFor(element)?.references;
  var lookupInterface = references?[name]?.lookupInterface;
  if (lookupInterface == null) return null;
  var container = element.packageGraph.getModelForElement(lookupInterface);
  return container is InheritingContainer ? container : null;
}

/// Creates a [MatchingLinkResult] for [referenceText], the text of a doc
/// comment reference found in the doc comment attached to [element].
@visibleForTesting
MatchingLinkResult getMatchingLinkElement(
  String referenceText,
  Warnable element,
) {
  var result = _getMatchingLinkElement(referenceText, element);
  runtimeStats.totalReferences++;
  if (result.referable != null) {
    runtimeStats.resolvedReferences++;
  }
  return result;
}

class MarkdownDocument extends md.Document {
  /// Creates a document which resolves comment references as stemming from
  /// [element].
  factory MarkdownDocument.withElementLinkResolver(Warnable element) {
    md.Node? linkResolver(String name, [String? _]) =>
        _makeLinkNode(name, element);
    return MarkdownDocument._(
      inlineSyntaxes: [
        ..._markdownSyntaxes,
        _LinkSyntaxWithPreservedReferenceText(linkResolver),
      ],
      blockSyntaxes: _markdownBlockSyntaxes,
      linkResolver: linkResolver,
    );
  }

  MarkdownDocument._({
    super.blockSyntaxes,
    super.inlineSyntaxes,
    super.linkResolver,
  });

  /// Parses markdown text, collecting the first [md.Node] or all of them
  /// if [processFullText] is `true`.
  List<md.Node> parseMarkdownText(
    String text, {
    required bool processFullText,
  }) {
    var lines = LineSplitter.split(text)
        .map(md.Line.new)
        .toList(growable: false);
    var nodes = md.BlockParser(
      lines,
      this,
    ).parseLines().toList(growable: false);
    if (!processFullText && nodes.isNotEmpty) {
      nodes = [nodes.first];
    }
    _parseInlineContent(nodes);
    return nodes;
  }

  // From package:markdown/src/document.dart
  // TODO(jcollins-g): consider making this a public method in markdown package
  void _parseInlineContent(List<md.Node> nodes) {
    for (var i = 0; i < nodes.length; i++) {
      var node = nodes[i];
      if (node is md.UnparsedContent) {
        var inlineNodes = md.InlineParser(node.textContent, this).parse();
        nodes.removeAt(i);
        nodes.insertAll(i, inlineNodes);
        i += inlineNodes.length - 1;
      } else if (node is md.Element && node.children != null) {
        _parseInlineContent(node.children!);
      }
    }
  }

  /// A link resolver which resolves [referenceText] as stemming from [element].
  static md.Node? _makeLinkNode(String referenceText, Warnable element) {
    if (referenceText.isEmpty) {
      return null;
    }
    var result = getMatchingLinkElement(referenceText, element);
    var textContent = _htmlEscape.convert(referenceText);
    var linkedElement = result.referable;
    // Avoid claiming documentation is inherited when it comes from the
    // current element.
    Set<Warnable> referredFrom() =>
        {if (element is ModelElement) ...element.documentationFrom}
          ..remove(element);
    if (linkedElement != null) {
      if (_isUnresolvedByAnalyzer(referenceText, element)) {
        runtimeStats.unscopedReferences++;
        element.warn(
          PackageWarning.unscopedDocReference,
          message: referenceText,
          referredFrom: referredFrom(),
        );
      } else if (_differingAnalyzerTarget(referenceText, element, linkedElement)
          case var analyzerTarget?) {
        runtimeStats.differentTargetReferences++;
        element.warn(
          PackageWarning.docReferenceTargetDiffers,
          message:
              '[$referenceText] links to '
              '${linkedElement.fullyQualifiedName}, the analyzer resolves '
              'it to ${_describe(analyzerTarget)}',
          referredFrom: referredFrom(),
        );
      }

      // If the element has a separate name to use in documentation, prefer it.
      if (linkedElement.documentedName case var name?) {
        textContent = name;
      }

      if (linkedElement.href case var href?) {
        var anchor = md.Element.text('a', textContent);
        if (linkedElement is ModelElement && linkedElement.isDeprecated) {
          anchor.attributes['class'] = 'deprecated';
        }
        // `package:markdown` writes attribute values verbatim, so they must be
        // escaped here.
        anchor.attributes['href'] = htmlAttributeEscape.convert(href);
        return anchor;
      } else {
        // Otherwise this would be `linkedElement.linkedName`, but link bodies
        // are slightly different for doc references.
        return md.Element.text('code', textContent);
      }
    } else {
      element.warn(
        PackageWarning.unresolvedDocReference,
        message: referenceText,
        referredFrom: referredFrom(),
      );
      return md.Element.text('code', textContent);
    }
  }

  /// Whether the analyzer could not resolve [referenceText] in the doc comment
  /// rendered for [element].
  ///
  /// [element] is the element whose documentation is being rendered; the
  /// comment itself may be inherited from another element. These are the
  /// references that the `comment_references` lint reports.
  static bool _isUnresolvedByAnalyzer(String referenceText, Warnable element) {
    var unresolved = _commentDataFor(element)?.unresolvedReferences;
    if (unresolved == null || unresolved.isEmpty) return false;
    return unresolved.contains(_analyzerNameOf(referenceText));
  }

  /// The element the analyzer resolved [referenceText] to in the doc comment
  /// rendered for [element], if it differs from [linkedElement], which dartdoc
  /// resolved it to.
  ///
  /// Returns `null` when the analyzer did not resolve the reference, or when
  /// both resolve it to the same element.
  static Element? _differingAnalyzerTarget(
    String referenceText,
    Warnable element,
    Referable linkedElement,
  ) {
    var references = _commentDataFor(element)?.references;
    if (references == null || references.isEmpty) return null;
    var analyzerTarget = references[_analyzerNameOf(referenceText)]?.element;
    if (analyzerTarget == null) return null;
    var dartdocTarget = switch (linkedElement) {
      // A prefix links to its library, so compare the library's element. This
      // case must precede the general one: a `Prefix` is a `ModelElement`.
      Prefix(:var associatedLibrary) => associatedLibrary?.element,
      ModelElement(:var element) => element,
      // Not backed by an analyzer element, such as a category.
      _ => null,
    };
    if (dartdocTarget == null) return null;
    if (_normalize(analyzerTarget) == _normalize(dartdocTarget)) return null;
    return analyzerTarget;
  }

  /// The comment data of the doc comment rendered for [element].
  ///
  /// Prefers the element's own comment data. If it has none, the rendered doc
  /// comment may be inherited from another element.
  static CommentData? _commentDataFor(Warnable element) {
    if (element is! ModelElement) return null;
    return element.modelNode?.commentData ??
        element.documentationFrom.firstOrNull?.modelNode?.commentData;
  }

  /// [referenceText] in the form used as a key in [CommentData.references].
  static String _analyzerNameOf(String referenceText) =>
      ModelCommentReference(referenceText).referenceBy.join('.');

  /// Maps [element] to the element dartdoc's model would represent it with, so
  /// that an analyzer element and a dartdoc target can be compared.
  ///
  /// The two can denote the same declaration through different elements:
  ///
  /// * A member reached through a generic supertype is a substituted copy of
  ///   its declaration on the analyzer side; dartdoc holds the declaration.
  ///   Both are mapped to the declaration, [Element.baseElement].
  /// * A bare prefix is a `PrefixElement` on the analyzer side; dartdoc links
  ///   the library it imports. Both are mapped to the library.
  /// * A property is one of its accessors on the analyzer side, either the
  ///   implicit getter of a field or an explicit getter or setter; dartdoc
  ///   links the variable, which is synthetic when an accessor is the
  ///   declaration. Both are mapped to the variable.
  static Element? _normalize(Element element) {
    var base = element.baseElement;
    return switch (base) {
      PrefixElement(:var scopeLibraries) => scopeLibraries.singleOrNull,
      PropertyAccessorElement(:var variable) => variable,
      _ => base,
    };
  }

  /// A short description of [element] for a warning message: its library URI
  /// and its qualified name within the library, or, for a prefix, its name and
  /// the libraries it imports.
  static String _describe(Element element) {
    if (element is PrefixElement) {
      var libraries = element.scopeLibraries.map((l) => l.uri).join(', ');
      return 'prefix ${element.displayName} ($libraries)';
    }
    var names = <String>[];
    for (Element? e = element; e != null; e = e.enclosingElement) {
      if (e is LibraryElement) {
        return '${e.uri} ${names.join('.')}'.trimRight();
      }
      names.insert(0, e.displayName);
    }
    return names.join('.');
  }
}

/// A custom markdown link syntax that preserves first-label text for fallback
/// doc links of the form `[text][target]`.
class _LinkSyntaxWithPreservedReferenceText extends md.LinkSyntax {
  md.Node? _resolvedNode;

  factory _LinkSyntaxWithPreservedReferenceText(md.Resolver resolve) {
    late final _LinkSyntaxWithPreservedReferenceText syntax;
    syntax = _LinkSyntaxWithPreservedReferenceText._(
      (label, [text]) => syntax._resolvedNode = resolve(label, text),
    );
    return syntax;
  }

  _LinkSyntaxWithPreservedReferenceText._(md.Resolver resolve)
    : super(linkResolver: resolve);

  @override
  Iterable<md.Node>? close(
    md.InlineParser parser,
    covariant md.SimpleDelimiter opener,
    md.Delimiter? closer, {
    required List<md.Node> Function() getChildren,
    String? tag,
  }) {
    final textEnd = parser.pos;
    List<md.Node>? parsedText;
    try {
      final nodes = super.close(
        parser,
        opener,
        closer,
        tag: tag,
        getChildren: () => parsedText = getChildren(),
      );
      final resolved = _resolvedNode;
      final textNodes = parsedText;
      // For a resolver result, LinkSyntax stops at the first ']' for a shortcut
      // reference and two characters later for a collapsed reference. A full
      // reference consumes a nonempty second label and its brackets.
      if (parser.pos <= textEnd + 2 ||
          resolved is! md.Element ||
          !identical(nodes?.singleOrNull, resolved) ||
          textNodes == null) {
        return nodes;
      }

      // For a full reference without a link destination, render the label as-is.
      if (resolved.tag == 'code') return textNodes;
      resolved.children!
        ..clear()
        ..addAll(textNodes);
      return nodes;
    } finally {
      _resolvedNode = null;
    }
  }
}

class _InlineCodeSyntax extends md.InlineSyntax {
  _InlineCodeSyntax() : super(r'\[:\s?((?:.|\n)*?)\s?:\]');

  @override
  bool onMatch(md.InlineParser parser, Match match) {
    var element = md.Element.text('code', _htmlEscape.convert(match[1]!));
    parser.addNode(element);
    return true;
  }
}

class _AutolinkWithoutScheme extends md.AutolinkSyntax {
  @override
  bool onMatch(md.InlineParser parser, Match match) {
    var url = match[1]!;
    var text = _htmlEscape.convert(url).replaceFirst(_hideSchemas, '');
    var anchor = md.Element.text('a', text);
    anchor.attributes['href'] = url;
    parser.addNode(anchor);

    return true;
  }
}

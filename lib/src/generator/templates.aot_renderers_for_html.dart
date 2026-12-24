// GENERATED CODE. DO NOT EDIT.
//
// To change the contents of this library, make changes to the builder source
// files in the tool/mustachio/ directory.

// Some deduplicated render functions are generated but not used.
// TODO(srawlins): Detect these and do not write them.
// ignore_for_file: unused_element
// Sometimes we enter a new section which triggers creating a new variable, but
// the variable is not used; generally when the section is checking if a
// non-bool, non-Iterable field is non-null.
// ignore_for_file: unused_local_variable
// ignore_for_file: non_constant_identifier_names, unnecessary_string_escapes

import 'dart:convert';

import 'package:dartdoc/src/generator/template_data.dart';
import 'package:dartdoc/src/model/accessor.dart';
import 'package:dartdoc/src/model/category.dart';
import 'package:dartdoc/src/model/class.dart';
import 'package:dartdoc/src/model/constructor.dart';
import 'package:dartdoc/src/model/container.dart';
import 'package:dartdoc/src/model/documentable.dart';
import 'package:dartdoc/src/model/enum.dart';
import 'package:dartdoc/src/model/extension.dart';
import 'package:dartdoc/src/model/extension_type.dart';
import 'package:dartdoc/src/model/field.dart';
import 'package:dartdoc/src/model/inheriting_container.dart';
import 'package:dartdoc/src/model/library.dart';
import 'package:dartdoc/src/model/method.dart';
import 'package:dartdoc/src/model/mixin.dart';
import 'package:dartdoc/src/model/model_element.dart';
import 'package:dartdoc/src/model/model_function.dart';
import 'package:dartdoc/src/model/package.dart';
import 'package:dartdoc/src/model/top_level_variable.dart';
import 'package:dartdoc/src/model/typedef.dart';
import 'package:dartdoc/src/warnings.dart';

String renderCategory(CategoryTemplateData context0) {
  final buffer = StringBuffer();
  buffer.write(_renderCategory_partial_head_0(context0));
  buffer.writeln();
  buffer.write('''<div id="dartdoc-main-content" class="main-content">''');
  var context1 = context0.self;
  buffer.writeln();
  buffer.write('''  <h1><span class="kind-category">''');
  buffer.writeEscaped(context1.name);
  buffer.write('''</span> ''');
  buffer.writeEscaped(context1.kind.toString());
  buffer.write('''</h1>
  ''');
  buffer.write(_renderCategory_partial_documentation_1(context1));
  buffer.writeln();
  if (context1.hasPublicLibraries) {
    buffer.writeln();
    buffer.write('''  <section class="summary offset-anchor" id="libraries">
    <h2>Libraries</h2>
    <dl>''');
    var context2 = context1.publicLibrariesSorted;
    for (var context3 in context2) {
      buffer.write('\n      ');
      buffer.write(_renderCategory_partial_library_2(context3));
    }
    buffer.writeln();
    buffer.write('''    </dl>
  </section>''');
  }
  buffer.writeln();
  if (context1.hasPublicClasses) {
    buffer.writeln();
    buffer.write('''  <section class="summary offset-anchor" id="classes">
    <h2>Classes</h2>
    <dl>''');
    var context4 = context1.publicClassesSorted;
    for (var context5 in context4) {
      buffer.write('\n      ');
      buffer.write(_renderCategory_partial_container_3(context5));
    }
    buffer.writeln();
    buffer.write('''    </dl>
  </section>''');
  }
  buffer.writeln();
  if (context1.hasPublicMixins) {
    buffer.writeln();
    buffer.write('''  <section class="summary offset-anchor" id="mixins">
    <h2>Mixins</h2>
    <dl>''');
    var context6 = context1.publicMixinsSorted;
    for (var context7 in context6) {
      buffer.write('\n      ');
      buffer.write(_renderCategory_partial_container_3(context7));
    }
    buffer.writeln();
    buffer.write('''    </dl>
  </section>''');
  }
  buffer.writeln();
  if (context1.hasPublicExtensions) {
    buffer.writeln();
    buffer.write('''  <section class="summary offset-anchor" id="extensions">
    <h2>Extensions</h2>
    <dl>''');
    var context8 = context1.publicExtensionsSorted;
    for (var context9 in context8) {
      buffer.write('\n      ');
      buffer.write(_renderCategory_partial_extension_5(context9));
    }
    buffer.writeln();
    buffer.write('''    </dl>
  </section>''');
  }
  buffer.writeln();
  if (context1.hasPublicConstants) {
    buffer.writeln();
    buffer.write('''  <section class="summary offset-anchor" id="constants">
    <h2>Constants</h2>
    <dl class="properties">''');
    var context10 = context1.publicConstantsSorted;
    for (var context11 in context10) {
      buffer.write('\n      ');
      buffer.write(_renderCategory_partial_constant_6(context11));
    }
    buffer.writeln();
    buffer.write('''    </dl>
  </section>''');
  }
  buffer.writeln();
  if (context1.hasPublicProperties) {
    buffer.writeln();
    buffer.write('''  <section class="summary offset-anchor" id="properties">
    <h2>Properties</h2>
    <dl class="properties">''');
    var context12 = context1.publicPropertiesSorted;
    for (var context13 in context12) {
      buffer.write('\n      ');
      buffer.write(_renderCategory_partial_property_7(context13));
    }
    buffer.writeln();
    buffer.write('''    </dl>
  </section>''');
  }
  buffer.writeln();
  if (context1.hasPublicFunctions) {
    buffer.writeln();
    buffer.write('''  <section class="summary offset-anchor" id="functions">
    <h2>Functions</h2>
    <dl class="callables">''');
    var context14 = context1.publicFunctionsSorted;
    for (var context15 in context14) {
      buffer.write('\n      ');
      buffer.write(_renderCategory_partial_callable_8(context15));
    }
    buffer.writeln();
    buffer.write('''    </dl>
  </section>''');
  }
  buffer.writeln();
  if (context1.hasPublicEnums) {
    buffer.writeln();
    buffer.write('''  <section class="summary offset-anchor" id="enums">
    <h2>Enums</h2>
    <dl>''');
    var context16 = context1.publicEnumsSorted;
    for (var context17 in context16) {
      buffer.write('\n      ');
      buffer.write(_renderCategory_partial_container_3(context17));
    }
    buffer.writeln();
    buffer.write('''    </dl>
  </section>''');
  }
  buffer.writeln();
  if (context1.hasPublicTypedefs) {
    buffer.writeln();
    buffer.write('''  <section class="summary offset-anchor" id="typedefs">
    <h2>Typedefs</h2>
    <dl class="callables">''');
    var context18 = context1.publicTypedefsSorted;
    for (var context19 in context18) {
      buffer.write('\n      ');
      buffer.write(_renderCategory_partial_typedef_10(context19));
    }
    buffer.writeln();
    buffer.write('''    </dl>
  </section>''');
  }
  buffer.writeln();
  if (context1.hasPublicExceptions) {
    buffer.writeln();
    buffer.write('''  <section class="summary offset-anchor" id="exceptions">
    <h2>Exceptions / Errors</h2>
    <dl>''');
    var context20 = context1.publicExceptionsSorted;
    for (var context21 in context20) {
      buffer.write('\n      ');
      buffer.write(_renderCategory_partial_container_3(context21));
    }
    buffer.writeln();
    buffer.write('''    </dl>
  </section>''');
  }
  buffer.writeln();
  buffer.write('''</div> <!-- /.main-content -->
<div id="dartdoc-sidebar-left" class="sidebar sidebar-offcanvas-left">
  ''');
  buffer.write(_renderCategory_partial_search_sidebar_12(context0));
  buffer.writeln();
  buffer.write('''  <h5><span class="package-name">''');
  buffer.writeEscaped(context0.parent!.name);
  buffer.write('''</span> <span class="package-kind">''');
  buffer.writeEscaped(context0.parent!.kind.toString());
  buffer.write('''</span></h5>
  ''');
  buffer.write(_renderCategory_partial_packages_13(context0));
  buffer.writeln();
  buffer.write('''</div>
<div id="dartdoc-sidebar-right" class="sidebar sidebar-offcanvas-right">
  <h5>''');
  buffer.writeEscaped(context0.self.name);
  buffer.write(' ');
  buffer.writeEscaped(context0.self.kind.toString());
  buffer.write('''</h5>
  ''');
  buffer.write(_renderCategory_partial_sidebar_for_category_14(context0));
  buffer.writeln();
  buffer.write('''</div>
<!--/sidebar-offcanvas-right-->
''');
  buffer.write(_renderCategory_partial_footer_15(context0));
  buffer.writeln();

  return buffer.toString();
}

String renderCategoryRedirect(CategoryTemplateData context0) {
  final buffer = StringBuffer();
  buffer.write('''<!DOCTYPE html>
<html lang="en">
  <head>
    <link rel="canonical" href="''');
  var context1 = context0.relCanonicalPrefix;
  if (context1 != null) {
    buffer.write(context0.relCanonicalPrefix);
    buffer.write('''/''');
    buffer.write(context0.bareHref);
  }
  if (context0.relCanonicalPrefix == null) {
    if (context0.useBaseHref) {
      var context2 = context0.htmlBase;
      buffer.write(context0.htmlBase);
    }
    buffer.write(context0.escapedHref);
  }
  buffer.write('''" />
    <meta http-equiv="refresh" content="0; url=''');
  if (context0.useBaseHref) {
    var context3 = context0.htmlBase;
    buffer.write(context0.htmlBase);
  }
  buffer.write(context0.escapedHref);
  buffer.write('''" />
  </head>
  <body>
    <p><a href="''');
  if (context0.useBaseHref) {
    var context4 = context0.htmlBase;
    buffer.write(context0.htmlBase);
  }
  buffer.write(context0.escapedHref);
  buffer.write('''">New URL</a></p>
  </body>
</html>
''');

  return buffer.toString();
}

String renderClass(ClassTemplateData context0) {
  final buffer = StringBuffer();
  buffer.write(_renderClass_partial_head_0(context0));
  buffer.writeln();
  buffer.write('''<div
    id="dartdoc-main-content"
    class="main-content"
    data-above-sidebar="''');
  buffer.writeEscaped(context0.aboveSidebarPath);
  buffer.write('''"
    data-below-sidebar="''');
  buffer.writeEscaped(context0.belowSidebarPath);
  buffer.write('''">''');
  var context1 = context0.self;
  buffer.writeln();
  buffer.write('''    <div>''');
  buffer.write(_renderClass_partial_source_link_1(context1));
  buffer.write('''<h1><span class="kind-class">''');
  buffer.write(context1.nameWithGenerics);
  buffer.write('''</span> ''');
  buffer.writeEscaped(context1.kind.toString());
  buffer.write(' ');
  buffer.write(_renderClass_partial_tags_2(context1));
  buffer.write(' ');
  buffer.write(
    __renderCategory_partial_container_3_partial_categorization_0(context1),
  );
  buffer.write('''</h1></div>''');
  buffer.write('\n  ');
  buffer.write(_renderClass_partial_deprecated_library_banner_4(context0));
  buffer.writeln();
  var context2 = context0.clazz;
  buffer.write('\n    ');
  buffer.write(_renderClass_partial_documentation_5(context2));
  buffer.writeln();
  if (context2.hasModifiers) {
    buffer.writeln();
    buffer.write('''    <section>
      <dl class="dl-horizontal">
        ''');
    buffer.write(_renderClass_partial_super_chain_6(context2));
    buffer.write('\n        ');
    buffer.write(_renderClass_partial_interfaces_7(context2));
    buffer.write('\n        ');
    buffer.write(_renderClass_partial_mixed_in_types_8(context2));
    buffer.writeln();
    if (context2.hasPublicImplementers) {
      buffer.writeln();
      buffer.write('''          <dt>Implementers</dt>
          <dd><ul class="comma-separated clazz-relationships">''');
      var context3 = context2.publicImplementersSorted;
      for (var context4 in context3) {
        buffer.writeln();
        buffer.write('''              <li>''');
        buffer.write(context4.linkedName);
        buffer.write('''</li>''');
      }
      buffer.writeln();
      buffer.write('''          </ul></dd>''');
    }
    buffer.write('\n\n        ');
    buffer.write(_renderClass_partial_available_extensions_9(context2));
    buffer.write('\n        ');
    buffer.write(_renderClass_partial_container_annotations_10(context2));
    buffer.writeln();
    buffer.write('''      </dl>
    </section>''');
  }
  buffer.write('\n\n    ');
  buffer.write(_renderClass_partial_constructors_11(context2));
  buffer.write('\n    ');
  buffer.write(_renderClass_partial_instance_fields_12(context2));
  buffer.write('\n    ');
  buffer.write(_renderClass_partial_instance_methods_13(context2));
  buffer.write('\n    ');
  buffer.write(_renderClass_partial_instance_operators_14(context2));
  buffer.write('\n    ');
  buffer.write(_renderClass_partial_static_properties_15(context2));
  buffer.write('\n    ');
  buffer.write(_renderClass_partial_static_methods_16(context2));
  buffer.write('\n    ');
  buffer.write(_renderClass_partial_static_constants_17(context2));
  buffer.writeln();
  buffer.write('''  </div> <!-- /.main-content -->
  <div id="dartdoc-sidebar-left" class="sidebar sidebar-offcanvas-left">
    ''');
  buffer.write(_renderClass_partial_search_sidebar_18(context0));
  buffer.writeln();
  buffer.write('''    <h5>''');
  buffer.writeEscaped(context0.parent!.name);
  buffer.write(' ');
  buffer.writeEscaped(context0.parent!.kind.toString());
  buffer.write('''</h5>
    <div id="dartdoc-sidebar-left-content"></div>
  </div>
  <div id="dartdoc-sidebar-right" class="sidebar sidebar-offcanvas-right">
  </div><!--/.sidebar-offcanvas-->
''');
  buffer.write(_renderClass_partial_footer_19(context0));
  buffer.writeln();

  return buffer.toString();
}

String renderConstructor(ConstructorTemplateData context0) {
  final buffer = StringBuffer();
  buffer.write(_renderConstructor_partial_head_0(context0));
  buffer.writeln();
  buffer.write('''  <div
      id="dartdoc-main-content"
      class="main-content"
      data-above-sidebar="''');
  buffer.writeEscaped(context0.aboveSidebarPath);
  buffer.write('''"
      data-below-sidebar="''');
  buffer.writeEscaped(context0.belowSidebarPath);
  buffer.write('''">''');
  var context1 = context0.self;
  buffer.writeln();
  buffer.write('''      <div>''');
  buffer.write(_renderConstructor_partial_source_link_1(context1));
  buffer.write('''<h1><span class="kind-constructor">''');
  buffer.write(context1.nameWithGenerics);
  buffer.write('''</span> ''');
  buffer.writeEscaped(context1.kind.toString());
  buffer.write(' ');
  buffer.write(_renderConstructor_partial_tags_2(context1));
  buffer.write('''</h1></div>''');
  buffer.write('\n    ');
  buffer.write(
    _renderConstructor_partial_deprecated_library_banner_3(context0),
  );
  buffer.writeln();
  var context2 = context0.constructor;
  buffer.writeln();
  buffer.write('''    <section class="multi-line-signature">
      ''');
  buffer.write(_renderConstructor_partial_annotations_4(context2));
  if (context2.isConst) {
    buffer.write('''const''');
  }
  buffer.writeln();
  buffer.write('''      <span class="name ''');
  if (context2.isDeprecated) {
    buffer.write('''deprecated''');
  }
  buffer.write('''">''');
  buffer.write(context2.nameWithGenerics);
  buffer.write('''</span>(<wbr>''');
  if (context2.hasParameters) {
    buffer.write(context2.linkedParamsLines);
  }
  buffer.write(''')
    </section>
    ''');
  buffer.write(_renderConstructor_partial_documentation_5(context2));
  buffer.write('\n\n    ');
  buffer.write(_renderConstructor_partial_source_code_6(context2));
  buffer.writeln();
  buffer.writeln();
  buffer.write('''  </div> <!-- /.main-content -->
  <div id="dartdoc-sidebar-left" class="sidebar sidebar-offcanvas-left">
    ''');
  buffer.write(_renderConstructor_partial_search_sidebar_7(context0));
  buffer.writeln();
  buffer.write('''    <h5>''');
  buffer.writeEscaped(context0.parent!.name);
  buffer.write(' ');
  buffer.writeEscaped(context0.parent!.kind.toString());
  buffer.write('''</h5>
    <div id="dartdoc-sidebar-left-content"></div>
  </div><!--/.sidebar-offcanvas-left-->
  <div id="dartdoc-sidebar-right" class="sidebar sidebar-offcanvas-right">
  </div><!--/.sidebar-offcanvas-->
''');
  buffer.write(_renderConstructor_partial_footer_8(context0));
  buffer.writeln();

  return buffer.toString();
}

String renderEnum(EnumTemplateData context0) {
  final buffer = StringBuffer();
  buffer.write(_renderEnum_partial_head_0(context0));
  buffer.writeln();
  buffer.write('''<div
    id="dartdoc-main-content"
    class="main-content"
    data-above-sidebar="''');
  buffer.writeEscaped(context0.aboveSidebarPath);
  buffer.write('''"
    data-below-sidebar="''');
  buffer.writeEscaped(context0.belowSidebarPath);
  buffer.write('''">''');
  var context1 = context0.self;
  buffer.writeln();
  buffer.write('''    <div>''');
  buffer.write(_renderEnum_partial_source_link_1(context1));
  buffer.writeln();
  buffer.write('''      <h1>
        <span class="kind-enum">''');
  buffer.write(context1.nameWithGenerics);
  buffer.write('''</span>
        ''');
  buffer.writeEscaped(context1.kind.toString());
  buffer.write(' ');
  buffer.write(_renderEnum_partial_tags_2(context1));
  buffer.write(' ');
  buffer.write(
    __renderCategory_partial_container_3_partial_categorization_0(context1),
  );
  buffer.writeln();
  buffer.write('''      </h1>
    </div>''');
  buffer.write('\n  ');
  buffer.write(_renderEnum_partial_deprecated_library_banner_4(context0));
  buffer.writeln();
  var context2 = context0.eNum;
  buffer.write('\n    ');
  buffer.write(_renderEnum_partial_documentation_5(context2));
  buffer.writeln();
  if (context2.hasModifiers) {
    buffer.writeln();
    buffer.write('''      <section>
        <dl class="dl-horizontal">
          ''');
    buffer.write(_renderEnum_partial_super_chain_6(context2));
    buffer.write('\n          ');
    buffer.write(_renderEnum_partial_interfaces_7(context2));
    buffer.write('\n          ');
    buffer.write(_renderEnum_partial_mixed_in_types_8(context2));
    buffer.write('\n          ');
    buffer.write(_renderEnum_partial_available_extensions_9(context2));
    buffer.write('\n          ');
    buffer.write(_renderEnum_partial_container_annotations_10(context2));
    buffer.writeln();
    buffer.write('''        </dl>
      </section>''');
  }
  buffer.writeln();
  if (context2.hasPublicEnumValues) {
    buffer.writeln();
    buffer.write('''      <section class="summary offset-anchor" id="values">
        <h2>Values</h2>
        <dl class="properties">''');
    var context3 = context2.publicEnumValues;
    for (var context4 in context3) {
      buffer.write('\n            ');
      buffer.write(
        __renderClass_partial_static_constants_17_partial_constant_0(context4),
      );
    }
    buffer.writeln();
    buffer.write('''        </dl>
      </section>''');
  }
  buffer.write('\n\n    ');
  buffer.write(_renderEnum_partial_instance_fields_12(context2));
  buffer.write('\n    ');
  buffer.write(_renderEnum_partial_instance_methods_13(context2));
  buffer.write('\n    ');
  buffer.write(_renderEnum_partial_instance_operators_14(context2));
  buffer.write('\n    ');
  buffer.write(_renderEnum_partial_static_properties_15(context2));
  buffer.write('\n    ');
  buffer.write(_renderEnum_partial_static_methods_16(context2));
  buffer.write('\n    ');
  buffer.write(_renderEnum_partial_static_constants_17(context2));
  buffer.writeln();
  buffer.write('''</div><!-- /.main-content -->
<div id="dartdoc-sidebar-left" class="sidebar sidebar-offcanvas-left">
  ''');
  buffer.write(_renderEnum_partial_search_sidebar_18(context0));
  buffer.writeln();
  buffer.write('''  <h5>''');
  buffer.writeEscaped(context0.parent!.name);
  buffer.write(' ');
  buffer.writeEscaped(context0.parent!.kind.toString());
  buffer.write('''</h5>
  <div id="dartdoc-sidebar-left-content"></div>
</div>
<div id="dartdoc-sidebar-right" class="sidebar sidebar-offcanvas-right">
</div><!-- /.sidebar-offcanvas -->
''');
  buffer.write(_renderEnum_partial_footer_19(context0));
  buffer.writeln();

  return buffer.toString();
}

String renderError(PackageTemplateData context0) {
  final buffer = StringBuffer();
  buffer.write(_renderError_partial_head_0(context0));
  buffer.writeln();
  buffer.write('''<div id="dartdoc-main-content" class="main-content">
  <h1>404: Something\'s gone wrong :-(</h1>
  <section class="desc">
    <p>
      You\'ve tried to visit a page that doesn\'t exist. Luckily this site has
      other <a href="index.html">pages</a>.
    </p>
    <div>
      If you were looking for something specific, try searching:
      <form class="search-body" role="search">
        <div class="tt-wrapper"><input
          type="text"
          id="search-body"
          autocomplete="off"
          class="form-control typeahead tt-input"
          placeholder="Search API Docs"
          aria-label="Search API Docs"
          spellcheck="false"
        /></div>
      </form>
    </div>
  </section>
</div>
<!-- /.main-content -->
<div id="dartdoc-sidebar-left" class="sidebar sidebar-offcanvas-left">
  ''');
  buffer.write(_renderError_partial_search_sidebar_1(context0));
  buffer.writeln();
  buffer.write('''  <h5>
    <span class="package-name">''');
  buffer.writeEscaped(context0.self.name);
  buffer.write('''</span>
    <span class="package-kind">''');
  buffer.writeEscaped(context0.self.kind.toString());
  buffer.write('''</span>
  </h5>
  ''');
  buffer.write(_renderError_partial_packages_2(context0));
  buffer.writeln();
  buffer.write('''</div>
<div id="dartdoc-sidebar-right" class="sidebar sidebar-offcanvas-right"></div>
''');
  buffer.write(_renderError_partial_footer_3(context0));
  buffer.writeln();

  return buffer.toString();
}

String renderExtension<T extends Extension>(ExtensionTemplateData<T> context0) {
  final buffer = StringBuffer();
  buffer.write(_renderExtension_partial_head_0(context0));
  buffer.writeln();
  buffer.write('''<div
    id="dartdoc-main-content"
    class="main-content extension-page"
    data-above-sidebar="''');
  buffer.writeEscaped(context0.aboveSidebarPath);
  buffer.write('''"
    data-below-sidebar="''');
  buffer.writeEscaped(context0.belowSidebarPath);
  buffer.write('''">''');
  var context1 = context0.self;
  buffer.writeln();
  buffer.write('''    <div>''');
  buffer.write(_renderExtension_partial_source_link_1(context1));
  buffer.write('''<h1><span class="kind-class">''');
  buffer.write(context1.nameWithGenerics);
  buffer.write('''</span> ''');
  buffer.writeEscaped(context1.kind.toString());
  buffer.write(' ');
  buffer.write(_renderExtension_partial_tags_2(context1));
  buffer.write(' ');
  buffer.write(
    __renderCategory_partial_container_3_partial_categorization_0(context1),
  );
  buffer.write('''</h1></div>''');
  buffer.write('\n  ');
  buffer.write(_renderExtension_partial_deprecated_library_banner_4(context0));
  buffer.writeln();
  var context2 = context0.extension;
  buffer.write('\n    ');
  buffer.write(_renderExtension_partial_documentation_5(context2));
  buffer.writeln();
  buffer.write('''    <section>
      <dl class="dl-horizontal">
        <dt>on</dt>
        <dd>
          <ul class="comma-separated clazz-relationships">
            <li>''');
  buffer.write(context2.extendedElement.linkedName);
  buffer.write('''</li>
          </ul>
        </dd>
      </dl>
      ''');
  buffer.write(_renderExtension_partial_container_annotations_6(context2));
  buffer.writeln();
  buffer.write('''    </section>
    ''');
  buffer.write(_renderExtension_partial_instance_fields_7(context2));
  buffer.write('\n    ');
  buffer.write(_renderExtension_partial_instance_methods_8(context2));
  buffer.write('\n    ');
  buffer.write(_renderExtension_partial_instance_operators_9(context2));
  buffer.write('\n    ');
  buffer.write(_renderExtension_partial_static_properties_10(context2));
  buffer.write('\n    ');
  buffer.write(_renderExtension_partial_static_methods_11(context2));
  buffer.write('\n    ');
  buffer.write(_renderExtension_partial_static_constants_12(context2));
  var context3 = context0.extension;
  buffer.writeln();
  buffer.write('''</div> <!-- /.main-content -->
<div id="dartdoc-sidebar-left" class="sidebar sidebar-offcanvas-left">
  ''');
  buffer.write(_renderExtension_partial_search_sidebar_13(context0));
  buffer.writeln();
  buffer.write('''  <h5>''');
  buffer.writeEscaped(context0.parent!.name);
  buffer.write(' ');
  buffer.writeEscaped(context0.parent!.kind.toString());
  buffer.write('''</h5>
  <div id="dartdoc-sidebar-left-content"></div>
</div>
<div id="dartdoc-sidebar-right" class="sidebar sidebar-offcanvas-right">
</div><!--/.sidebar-offcanvas-->
''');
  buffer.write(_renderExtension_partial_footer_14(context0));
  buffer.writeln();
  buffer.writeln();
  buffer.writeln();

  return buffer.toString();
}

String renderExtensionType<T extends ExtensionType>(
  ExtensionTypeTemplateData<T> context0,
) {
  final buffer = StringBuffer();
  buffer.write(_renderExtensionType_partial_head_0(context0));
  buffer.writeln();
  buffer.write('''<div
    id="dartdoc-main-content"
    class="main-content"
    data-above-sidebar="''');
  buffer.writeEscaped(context0.aboveSidebarPath);
  buffer.write('''"
    data-below-sidebar="''');
  buffer.writeEscaped(context0.belowSidebarPath);
  buffer.write('''">''');
  var context1 = context0.self;
  buffer.writeln();
  buffer.write('''    <div>''');
  buffer.write(_renderExtensionType_partial_source_link_1(context1));
  buffer.write('''<h1><span class="kind-class">''');
  buffer.write(context1.nameWithGenerics);
  buffer.write('''</span>
      ''');
  buffer.writeEscaped(context1.kind.toString());
  buffer.write(' ');
  buffer.write(_renderExtensionType_partial_tags_2(context1));
  buffer.write(' ');
  buffer.write(
    __renderCategory_partial_container_3_partial_categorization_0(context1),
  );
  buffer.write('''</h1></div>''');
  buffer.write('\n  ');
  buffer.write(
    _renderExtensionType_partial_deprecated_library_banner_4(context0),
  );
  buffer.writeln();
  var context2 = context0.extensionType;
  buffer.write('\n    ');
  buffer.write(_renderExtensionType_partial_documentation_5(context2));
  buffer.writeln();
  buffer.write('''    <section>
      <dl class="dl-horizontal">
        <dt>on</dt>
        <dd>
          <ul class="comma-separated clazz-relationships">''');
  var context3 = context2.representationType;
  buffer.writeln();
  buffer.write('''              <li>''');
  buffer.write(context3.linkedName);
  buffer.write('''</li>''');
  buffer.writeln();
  buffer.write('''          </ul>
        </dd>
        ''');
  buffer.write(_renderExtensionType_partial_interfaces_6(context2));
  buffer.writeln();
  if (context2.hasPublicImplementers) {
    buffer.writeln();
    buffer.write('''          <dt>Implementers</dt>
          <dd><ul class="comma-separated clazz-relationships">''');
    var context4 = context2.publicImplementersSorted;
    for (var context5 in context4) {
      buffer.writeln();
      buffer.write('''              <li>''');
      buffer.write(context5.linkedName);
      buffer.write('''</li>''');
    }
    buffer.writeln();
    buffer.write('''          </ul></dd>''');
  }
  buffer.write('\n        ');
  buffer.write(_renderExtensionType_partial_available_extensions_7(context2));
  buffer.writeln();
  buffer.write('''      </dl>
      ''');
  buffer.write(_renderExtensionType_partial_container_annotations_8(context2));
  buffer.writeln();
  buffer.write('''    </section>
    ''');
  buffer.write(_renderExtensionType_partial_constructors_9(context2));
  buffer.write('\n    ');
  buffer.write(_renderExtensionType_partial_instance_fields_10(context2));
  buffer.write('\n    ');
  buffer.write(_renderExtensionType_partial_instance_methods_11(context2));
  buffer.write('\n    ');
  buffer.write(_renderExtensionType_partial_instance_operators_12(context2));
  buffer.write('\n    ');
  buffer.write(_renderExtensionType_partial_static_properties_13(context2));
  buffer.write('\n    ');
  buffer.write(_renderExtensionType_partial_static_methods_14(context2));
  buffer.write('\n    ');
  buffer.write(_renderExtensionType_partial_static_constants_15(context2));
  buffer.writeln();
  buffer.writeln();
  buffer.write('''</div><!-- /.main-content -->
<div id="dartdoc-sidebar-left" class="sidebar sidebar-offcanvas-left">
  ''');
  buffer.write(_renderExtensionType_partial_search_sidebar_16(context0));
  buffer.writeln();
  buffer.write('''  <h5>''');
  buffer.writeEscaped(context0.parent!.name);
  buffer.write(' ');
  buffer.writeEscaped(context0.parent!.kind.toString());
  buffer.write('''</h5>
  <div id="dartdoc-sidebar-left-content"></div>
</div>
<div id="dartdoc-sidebar-right" class="sidebar sidebar-offcanvas-right">
</div><!--/.sidebar-offcanvas-->
''');
  buffer.write(_renderExtensionType_partial_footer_17(context0));
  buffer.writeln();

  return buffer.toString();
}

String renderFunction(FunctionTemplateData context0) {
  final buffer = StringBuffer();
  buffer.write(_renderFunction_partial_head_0(context0));
  buffer.writeln();
  buffer.write('''  <div
      id="dartdoc-main-content"
      class="main-content"
      data-above-sidebar="''');
  buffer.writeEscaped(context0.aboveSidebarPath);
  buffer.write('''"
      data-below-sidebar="''');
  buffer.writeEscaped(context0.belowSidebarPath);
  buffer.write('''">''');
  var context1 = context0.self;
  buffer.writeln();
  buffer.write('''      <div>''');
  buffer.write(_renderFunction_partial_source_link_1(context1));
  buffer.write('''<h1><span class="kind-function">''');
  buffer.write(context1.nameWithGenerics);
  buffer.write('''</span> ''');
  buffer.writeEscaped(context1.kind.toString());
  buffer.write(' ');
  buffer.write(_renderFunction_partial_tags_2(context1));
  buffer.write(' ');
  buffer.write(
    __renderCategory_partial_callable_8_partial_categorization_0(context1),
  );
  buffer.write('''</h1></div>''');
  buffer.write('\n    ');
  buffer.write(_renderFunction_partial_deprecated_library_banner_4(context0));
  buffer.writeln();
  var context2 = context0.function;
  buffer.writeln();
  buffer.write('''    <section class="multi-line-signature">
        ''');
  buffer.write(_renderFunction_partial_callable_multiline_5(context2));
  buffer.write('\n        ');
  buffer.write(
    __renderCategory_partial_callable_8_partial_attributes_1(context2),
  );
  buffer.writeln();
  buffer.write('''    </section>
    ''');
  buffer.write(_renderFunction_partial_documentation_7(context2));
  buffer.write('\n\n    ');
  buffer.write(_renderFunction_partial_source_code_8(context2));
  buffer.writeln();
  buffer.writeln();
  buffer.write('''  </div> <!-- /.main-content -->
  <div id="dartdoc-sidebar-left" class="sidebar sidebar-offcanvas-left">
    ''');
  buffer.write(_renderFunction_partial_search_sidebar_9(context0));
  buffer.writeln();
  buffer.write('''    <h5>''');
  buffer.writeEscaped(context0.parent!.name);
  buffer.write(' ');
  buffer.writeEscaped(context0.parent!.kind.toString());
  buffer.write('''</h5>
    <div id="dartdoc-sidebar-left-content"></div>
  </div><!--/.sidebar-offcanvas-left-->
  <div id="dartdoc-sidebar-right" class="sidebar sidebar-offcanvas-right">
  </div><!--/.sidebar-offcanvas-->
''');
  buffer.write(_renderFunction_partial_footer_10(context0));
  buffer.writeln();

  return buffer.toString();
}

String renderIndex(PackageTemplateData context0) {
  final buffer = StringBuffer();
  buffer.write(_renderError_partial_head_0(context0));
  buffer.writeln();
  buffer.write('''  <div id="dartdoc-main-content" class="main-content">''');
  var context1 = context0.defaultPackage;
  buffer.write('\n      ');
  buffer.write(_renderIndex_partial_documentation_1(context1));
  buffer.writeln();
  var context2 = context0.localPackages;
  for (var context3 in context2) {
    buffer.writeln();
    buffer.write('''      <section class="summary">''');
    if (context3.isFirstPackage) {
      buffer.writeln();
      buffer.write('''          <h2>Libraries</h2>''');
    }
    if (!context3.isFirstPackage) {
      buffer.writeln();
      buffer.write('''          <h2>''');
      buffer.writeEscaped(context3.name);
      buffer.write('''</h2>''');
    }
    buffer.writeln();
    buffer.write('''        <dl>''');
    var context4 = context3.defaultCategory;
    var context5 = context4.publicLibrariesSorted;
    for (var context6 in context5) {
      buffer.write('\n          ');
      buffer.write(_renderCategory_partial_library_2(context6));
    }
    var context7 = context3.categoriesWithPublicLibraries;
    for (var context8 in context7) {
      buffer.writeln();
      buffer.write('''          <h3>''');
      buffer.writeEscaped(context8.name);
      buffer.write('''</h3>''');
      if (context8.isDocumented) {
        buffer.writeln();
        buffer.write('''          <p>''');
        buffer.write(context8.oneLineDoc);
        buffer.write('''</p>''');
      }
      var context9 = context8.externalItems;
      for (var context10 in context9) {
        buffer.writeln();
        buffer.write('''            <dt>
              <span class="name">
                <a href="''');
        buffer.writeEscaped(context10.url);
        buffer.write('''" target="_blank">
                  ''');
        buffer.writeEscaped(context10.name);
        buffer.writeln();
        buffer.write('''                  <svg class="dartdoc-icon" viewBox="0 -960 960 960" width="1em" height="1em" fill="currentColor" aria-hidden="true"><path d="M200-120q-33 0-56.5-23.5T120-200v-560q0-33 23.5-56.5T200-840h280v80H200v560h560v-280h80v280q0 33-23.5 56.5T760-120H200Zm188-212-56-56 372-372H560v-80h280v280h-80v-144L388-332Z"/></svg>
                </a>
              </span>
            </dt>
            <dd>''');
        buffer.writeEscaped(context10.docs);
        buffer.write('''</dd>''');
      }
      var context11 = context8.publicLibrariesSorted;
      for (var context12 in context11) {
        buffer.write('\n            ');
        buffer.write(_renderCategory_partial_library_2(context12));
      }
    }
    buffer.writeln();
    buffer.write('''        </dl>
      </section>''');
  }
  buffer.writeln();
  buffer.write('''  </div> <!-- /.main-content -->
  <div id="dartdoc-sidebar-left" class="sidebar sidebar-offcanvas-left">
    ''');
  buffer.write(_renderError_partial_search_sidebar_1(context0));
  buffer.writeln();
  buffer.write('''    <h5 class="hidden-xs"><span class="package-name">''');
  buffer.writeEscaped(context0.self.name);
  buffer.write('''</span> <span class="package-kind">''');
  buffer.writeEscaped(context0.self.kind.toString());
  buffer.write('''</span></h5>
    ''');
  buffer.write(_renderError_partial_packages_2(context0));
  buffer.writeln();
  buffer.write('''  </div>
  <div id="dartdoc-sidebar-right" class="sidebar sidebar-offcanvas-right">
  </div>
''');
  buffer.write(_renderError_partial_footer_3(context0));
  buffer.writeln();

  return buffer.toString();
}

String renderLibrary(LibraryTemplateData context0) {
  final buffer = StringBuffer();
  buffer.write(_renderLibrary_partial_head_0(context0));
  buffer.writeln();
  buffer.write('''<div
    id="dartdoc-main-content"
    class="main-content"
    data-above-sidebar="''');
  buffer.writeEscaped(context0.aboveSidebarPath);
  buffer.write('''"
    data-below-sidebar="''');
  buffer.writeEscaped(context0.belowSidebarPath);
  buffer.write('''">
  ''');
  var context1 = context0.self;
  buffer.writeln();
  buffer.write('''    <div>
      ''');
  buffer.write(_renderLibrary_partial_source_link_1(context1));
  buffer.writeln();
  buffer.write('''      <h1>
        <span class="kind-library">''');
  buffer.write(context1.displayName);
  buffer.write('''</span>
        ''');
  buffer.writeEscaped(context1.kind.toString());
  buffer.write(' ');
  buffer.write(_renderLibrary_partial_tags_2(context1));
  buffer.write(' ');
  buffer.write(
    __renderCategory_partial_library_2_partial_categorization_0(context1),
  );
  buffer.writeln();
  buffer.write('''      </h1>
    </div>''');
  buffer.writeln();
  var context2 = context0.library;
  if (context2.isDeprecated) {
    buffer.writeln();
    buffer.write('''  <div class="markdown-alert markdown-alert-warning">
    <p class="markdown-alert-title">Deprecated</p>
    <p>This library is deprecated.''');
    var context3 = context2.library;
    if (context3.hasDeprecationMessage) {
      buffer.write(' ');
      buffer.write(context3.library.deprecationMessageHtml);
    }
    buffer.write('''</p>
  </div>''');
  }
  buffer.writeln();
  var context4 = context0.library;
  buffer.write('\n    ');
  buffer.write(_renderLibrary_partial_documentation_4(context4));
  buffer.writeln();
  var context5 = context0.library;
  if (context5.hasPublicClasses) {
    buffer.writeln();
    buffer.write('''    <section class="summary offset-anchor" id="classes">
      <h2>Classes</h2>
      <dl>''');
    var context6 = context5.library;
    var context7 = context6.publicClassesSorted;
    for (var context8 in context7) {
      buffer.write('\n          ');
      buffer.write(_renderCategory_partial_container_3(context8));
    }
    buffer.writeln();
    buffer.write('''      </dl>
    </section>''');
  }
  buffer.writeln();
  var context9 = context0.library;
  if (context9.hasPublicEnums) {
    buffer.writeln();
    buffer.write('''    <section class="summary offset-anchor" id="enums">
      <h2>Enums</h2>
      <dl>''');
    var context10 = context9.library;
    var context11 = context10.publicEnumsSorted;
    for (var context12 in context11) {
      buffer.write('\n          ');
      buffer.write(_renderCategory_partial_container_3(context12));
    }
    buffer.writeln();
    buffer.write('''      </dl>
    </section>''');
  }
  buffer.writeln();
  var context13 = context0.library;
  if (context13.hasPublicMixins) {
    buffer.writeln();
    buffer.write('''    <section class="summary offset-anchor" id="mixins">
      <h2>Mixins</h2>
      <dl>''');
    var context14 = context13.library;
    var context15 = context14.publicMixinsSorted;
    for (var context16 in context15) {
      buffer.write('\n          ');
      buffer.write(_renderCategory_partial_container_3(context16));
    }
    buffer.writeln();
    buffer.write('''      </dl>
    </section>''');
  }
  buffer.writeln();
  var context17 = context0.library;
  if (context17.hasPublicExtensionTypes) {
    buffer.writeln();
    buffer.write(
      '''    <section class="summary offset-anchor" id="extension-types">
      <h2>Extension Types</h2>
      <dl>''',
    );
    var context18 = context17.library;
    var context19 = context18.publicExtensionTypesSorted;
    for (var context20 in context19) {
      buffer.write('\n          ');
      buffer.write(_renderLibrary_partial_extension_type_8(context20));
    }
    buffer.writeln();
    buffer.write('''      </dl>
    </section>''');
  }
  buffer.writeln();
  var context21 = context0.library;
  if (context21.hasPublicExtensions) {
    buffer.writeln();
    buffer.write('''    <section class="summary offset-anchor" id="extensions">
      <h2>Extensions</h2>
      <dl>''');
    var context22 = context21.library;
    var context23 = context22.publicExtensionsSorted;
    for (var context24 in context23) {
      buffer.write('\n          ');
      buffer.write(_renderCategory_partial_extension_5(context24));
    }
    buffer.writeln();
    buffer.write('''      </dl>
    </section>''');
  }
  buffer.writeln();
  var context25 = context0.library;
  if (context25.hasPublicConstants) {
    buffer.writeln();
    buffer.write('''    <section class="summary offset-anchor" id="constants">
      <h2>Constants</h2>
      <dl class="properties">''');
    var context26 = context25.library;
    var context27 = context26.publicConstantsSorted;
    for (var context28 in context27) {
      buffer.write('\n          ');
      buffer.write(_renderCategory_partial_constant_6(context28));
    }
    buffer.writeln();
    buffer.write('''      </dl>
    </section>''');
  }
  buffer.writeln();
  var context29 = context0.library;
  if (context29.hasPublicProperties) {
    buffer.writeln();
    buffer.write('''    <section class="summary offset-anchor" id="properties">
      <h2>Properties</h2>
      <dl class="properties">''');
    var context30 = context29.library;
    var context31 = context30.publicPropertiesSorted;
    for (var context32 in context31) {
      buffer.write('\n          ');
      buffer.write(_renderCategory_partial_property_7(context32));
    }
    buffer.writeln();
    buffer.write('''      </dl>
    </section>''');
  }
  buffer.writeln();
  var context33 = context0.library;
  if (context33.hasPublicFunctions) {
    buffer.writeln();
    buffer.write('''    <section class="summary offset-anchor" id="functions">
      <h2>Functions</h2>
      <dl class="callables">''');
    var context34 = context33.library;
    var context35 = context34.publicFunctionsSorted;
    for (var context36 in context35) {
      buffer.write('\n          ');
      buffer.write(_renderCategory_partial_callable_8(context36));
    }
    buffer.writeln();
    buffer.write('''      </dl>
    </section>''');
  }
  buffer.writeln();
  var context37 = context0.library;
  if (context37.hasPublicTypedefs) {
    buffer.writeln();
    buffer.write('''    <section class="summary offset-anchor" id="typedefs">
      <h2>Typedefs</h2>
      <dl>''');
    var context38 = context37.library;
    var context39 = context38.publicTypedefsSorted;
    for (var context40 in context39) {
      buffer.write('\n          ');
      buffer.write(_renderCategory_partial_typedef_10(context40));
    }
    buffer.writeln();
    buffer.write('''      </dl>
    </section>''');
  }
  buffer.writeln();
  var context41 = context0.library;
  if (context41.hasPublicExceptions) {
    buffer.writeln();
    buffer.write('''    <section class="summary offset-anchor" id="exceptions">
      <h2>Exceptions / Errors</h2>
      <dl>''');
    var context42 = context41.library;
    var context43 = context42.publicExceptionsSorted;
    for (var context44 in context43) {
      buffer.write('\n          ');
      buffer.write(_renderCategory_partial_container_3(context44));
    }
    buffer.writeln();
    buffer.write('''      </dl>
    </section>''');
  }
  buffer.writeln();
  buffer.write('''  </div> <!-- /.main-content -->
  <div id="dartdoc-sidebar-left" class="sidebar sidebar-offcanvas-left">
    ''');
  buffer.write(_renderLibrary_partial_search_sidebar_15(context0));
  buffer.writeln();
  buffer.write('''    <h5><span class="package-name">''');
  buffer.writeEscaped(context0.parent!.name);
  buffer.write('''</span> <span class="package-kind">''');
  buffer.writeEscaped(context0.parent!.kind.toString());
  buffer.write('''</span></h5>
    ''');
  buffer.write(_renderLibrary_partial_packages_16(context0));
  buffer.writeln();
  buffer.write('''  </div>
  <div id="dartdoc-sidebar-right" class="sidebar sidebar-offcanvas-right">
    <h5>''');
  buffer.writeEscaped(context0.self.name);
  buffer.write(' ');
  buffer.writeEscaped(context0.self.kind.toString());
  buffer.write('''</h5>
  </div><!--/sidebar-offcanvas-right-->
''');
  buffer.write(_renderLibrary_partial_footer_17(context0));
  buffer.writeln();

  return buffer.toString();
}

String renderLibraryRedirect(LibraryTemplateData context0) {
  final buffer = StringBuffer();
  buffer.write('''<!DOCTYPE html>
<html lang="en">
  <head>
    <link rel="canonical" href="''');
  var context1 = context0.relCanonicalPrefix;
  if (context1 != null) {
    buffer.write(context0.relCanonicalPrefix);
    buffer.write('''/''');
    buffer.write(context0.bareHref);
  }
  if (context0.relCanonicalPrefix == null) {
    if (context0.useBaseHref) {
      var context2 = context0.htmlBase;
      buffer.write(context0.htmlBase);
    }
    buffer.write(context0.escapedHref);
  }
  buffer.write('''" />
    <meta http-equiv="refresh" content="0; url=''');
  if (context0.useBaseHref) {
    var context3 = context0.htmlBase;
    buffer.write(context0.htmlBase);
  }
  buffer.write(context0.escapedHref);
  buffer.write('''" />
  </head>
  <body>
    <p><a href="''');
  if (context0.useBaseHref) {
    var context4 = context0.htmlBase;
    buffer.write(context0.htmlBase);
  }
  buffer.write(context0.escapedHref);
  buffer.write('''">New URL</a></p>
  </body>
</html>''');

  return buffer.toString();
}

String renderMethod(MethodTemplateData context0) {
  final buffer = StringBuffer();
  buffer.write(_renderMethod_partial_head_0(context0));
  buffer.writeln();
  buffer.write('''<div
    id="dartdoc-main-content"
    class="main-content"
    data-above-sidebar="''');
  buffer.writeEscaped(context0.aboveSidebarPath);
  buffer.write('''"
    data-below-sidebar="''');
  buffer.writeEscaped(context0.belowSidebarPath);
  buffer.write('''">''');
  var context1 = context0.self;
  buffer.writeln();
  buffer.write('''    <div>''');
  buffer.write(_renderMethod_partial_source_link_1(context1));
  buffer.write('''<h1><span class="kind-method">''');
  buffer.write(context1.nameWithGenerics);
  buffer.write('''</span> ''');
  buffer.writeEscaped(context1.fullkind);
  buffer.write(' ');
  buffer.write(_renderMethod_partial_tags_2(context1));
  buffer.write('''</h1></div>''');
  buffer.write('\n  ');
  buffer.write(_renderMethod_partial_deprecated_library_banner_3(context0));
  buffer.writeln();
  var context2 = context0.method;
  buffer.writeln();
  buffer.write('''    <section class="multi-line-signature">
      ''');
  buffer.write(_renderMethod_partial_callable_multiline_4(context2));
  buffer.write('\n      ');
  buffer.write(
    ___renderClass_partial_instance_methods_13_partial_callable_0_partial_attributes_1(
      context2,
    ),
  );
  buffer.writeln();
  buffer.write('''    </section>
    ''');
  buffer.write(_renderMethod_partial_documentation_6(context2));
  buffer.write('\n\n    ');
  buffer.write(_renderMethod_partial_source_code_7(context2));
  buffer.writeln();
  buffer.writeln();
  buffer.write('''  </div> <!-- /.main-content -->
  <div id="dartdoc-sidebar-left" class="sidebar sidebar-offcanvas-left">
    ''');
  buffer.write(_renderMethod_partial_search_sidebar_8(context0));
  if (context0.isParentExtension) {
    buffer.writeln();
    buffer.write('''    <h5>''');
    buffer.writeEscaped(context0.parent!.name);
    buffer.write(' ');
    buffer.writeEscaped(context0.parent!.kind.toString());
    buffer.write(''' on ''');
    buffer.write(context0.parentAsExtension.extendedElement.linkedName);
    buffer.write('''</h5>''');
  }
  if (!context0.isParentExtension) {
    buffer.writeln();
    buffer.write('''    <h5>''');
    buffer.writeEscaped(context0.parent!.name);
    buffer.write(' ');
    buffer.writeEscaped(context0.parent!.kind.toString());
    buffer.write('''</h5>''');
  }
  buffer.writeln();
  buffer.write('''    <div id="dartdoc-sidebar-left-content"></div>
  </div><!--/.sidebar-offcanvas-->
  <div id="dartdoc-sidebar-right" class="sidebar sidebar-offcanvas-right">
</div><!--/.sidebar-offcanvas-->
''');
  buffer.write(_renderMethod_partial_footer_9(context0));
  buffer.writeln();

  return buffer.toString();
}

String renderMixin(MixinTemplateData context0) {
  final buffer = StringBuffer();
  buffer.write(_renderMixin_partial_head_0(context0));
  buffer.writeln();
  buffer.write('''<div
    id="dartdoc-main-content"
    class="main-content"
    data-above-sidebar="''');
  buffer.writeEscaped(context0.aboveSidebarPath);
  buffer.write('''"
    data-below-sidebar="''');
  buffer.writeEscaped(context0.belowSidebarPath);
  buffer.write('''">''');
  var context1 = context0.self;
  buffer.writeln();
  buffer.write('''    <div>''');
  buffer.write(_renderMixin_partial_source_link_1(context1));
  buffer.write('''<h1><span class="kind-mixin">''');
  buffer.write(context1.nameWithGenerics);
  buffer.write('''</span> ''');
  buffer.writeEscaped(context1.kind.toString());
  buffer.write(' ');
  buffer.write(_renderMixin_partial_tags_2(context1));
  buffer.write(' ');
  buffer.write(
    __renderCategory_partial_container_3_partial_categorization_0(context1),
  );
  buffer.write('''</h1></div>''');
  buffer.write('\n  ');
  buffer.write(_renderMixin_partial_deprecated_library_banner_4(context0));
  buffer.writeln();
  var context2 = context0.mixin;
  buffer.write('\n    ');
  buffer.write(_renderMixin_partial_documentation_5(context2));
  buffer.writeln();
  if (context2.hasModifiers) {
    buffer.writeln();
    buffer.write('''      <section>
        <dl class="dl-horizontal">''');
    if (context2.hasPublicSuperclassConstraints) {
      buffer.writeln();
      buffer.write('''            <dt>Superclass constraints</dt>
            <dd><ul class="comma-separated dark mixin-relationships">''');
      var context3 = context2.publicSuperclassConstraints;
      for (var context4 in context3) {
        buffer.writeln();
        buffer.write('''                <li>''');
        buffer.write(context4.linkedName);
        buffer.write('''</li>''');
      }
      buffer.writeln();
      buffer.write('''            </ul></dd>''');
    }
    buffer.write('\n\n          ');
    buffer.write(_renderMixin_partial_super_chain_6(context2));
    buffer.write('\n          ');
    buffer.write(_renderMixin_partial_interfaces_7(context2));
    buffer.writeln();
    if (context2.hasPublicImplementers) {
      buffer.writeln();
      buffer.write('''            <dt>Mixin applications</dt>
            <dd>
              <ul class="comma-separated mixin-relationships">''');
      var context5 = context2.publicImplementersSorted;
      for (var context6 in context5) {
        buffer.writeln();
        buffer.write('''                <li>''');
        buffer.write(context6.linkedName);
        buffer.write('''</li>''');
      }
      buffer.writeln();
      buffer.write('''              </ul>
            </dd>''');
    }
    buffer.write('\n          ');
    buffer.write(_renderMixin_partial_available_extensions_8(context2));
    buffer.write('\n\n          ');
    buffer.write(_renderMixin_partial_annotations_9(context2));
    buffer.writeln();
    buffer.write('''        </dl>
      </section>''');
  }
  buffer.write('\n\n    ');
  buffer.write(_renderMixin_partial_instance_fields_10(context2));
  buffer.write('\n    ');
  buffer.write(_renderMixin_partial_instance_methods_11(context2));
  buffer.write('\n    ');
  buffer.write(_renderMixin_partial_instance_operators_12(context2));
  buffer.write('\n    ');
  buffer.write(_renderMixin_partial_static_properties_13(context2));
  buffer.write('\n    ');
  buffer.write(_renderMixin_partial_static_methods_14(context2));
  buffer.write('\n    ');
  buffer.write(_renderMixin_partial_static_constants_15(context2));
  buffer.writeln();
  buffer.write('''</div> <!-- /.main-content -->
<div id="dartdoc-sidebar-left" class="sidebar sidebar-offcanvas-left">
  ''');
  buffer.write(_renderMixin_partial_search_sidebar_16(context0));
  buffer.writeln();
  buffer.write('''  <h5>''');
  buffer.writeEscaped(context0.parent!.name);
  buffer.write(' ');
  buffer.writeEscaped(context0.parent!.kind.toString());
  buffer.write('''</h5>
  <div id="dartdoc-sidebar-left-content"></div>
</div>
<div id="dartdoc-sidebar-right" class="sidebar sidebar-offcanvas-right">
</div><!--/.sidebar-offcanvas-->
''');
  buffer.write(_renderMixin_partial_footer_17(context0));
  buffer.writeln();

  return buffer.toString();
}

String renderProperty(PropertyTemplateData context0) {
  final buffer = StringBuffer();
  buffer.write(_renderProperty_partial_head_0(context0));
  buffer.writeln();
  buffer.write('''<div
    id="dartdoc-main-content"
    class="main-content"
    data-above-sidebar="''');
  buffer.writeEscaped(context0.aboveSidebarPath);
  buffer.write('''"
    data-below-sidebar="''');
  buffer.writeEscaped(context0.belowSidebarPath);
  buffer.write('''">''');
  var context1 = context0.self;
  buffer.writeln();
  buffer.write('''    <div>''');
  buffer.write(_renderProperty_partial_source_link_1(context1));
  buffer.write('''<h1><span class="kind-property">''');
  buffer.writeEscaped(context1.name);
  buffer.write('''</span> ''');
  buffer.writeEscaped(context1.kind.toString());
  buffer.write(' ');
  buffer.write(_renderProperty_partial_tags_2(context1));
  buffer.write('''</h1></div>''');
  buffer.write('\n  ');
  buffer.write(_renderProperty_partial_deprecated_library_banner_3(context0));
  buffer.writeln();
  var context2 = context0.self;
  buffer.write('\n    ');
  if (!context2.hasGetterOrSetter) {
    buffer.writeln();
    buffer.write('''      <section class="multi-line-signature">
        ''');
    buffer.write(_renderProperty_partial_annotations_4(context2));
    buffer.write('\n        ');
    buffer.write(context2.modelType.linkedName);
    buffer.write('\n        ');
    buffer.write(_renderProperty_partial_name_summary_5(context2));
    buffer.write('\n        ');
    buffer.write(
      ___renderClass_partial_instance_fields_12_partial_property_0_partial_attributes_1(
        context2,
      ),
    );
    buffer.writeln();
    buffer.write('''      </section>
      ''');
    buffer.write(_renderProperty_partial_documentation_7(context2));
    buffer.write('\n      ');
    buffer.write(_renderProperty_partial_source_code_8(context2));
  }
  buffer.write('\n\n    ');
  if (context2.hasGetterOrSetter) {
    if (context2.hasGetter) {
      buffer.write('\n        ');
      buffer.write(_renderProperty_partial_accessor_getter_9(context2));
    }
    buffer.writeln();
    if (context2.hasSetter) {
      buffer.write('\n        ');
      buffer.write(_renderProperty_partial_accessor_setter_10(context2));
    }
  }
  buffer.writeln();
  buffer.write('''</div> <!-- /.main-content -->
<div id="dartdoc-sidebar-left" class="sidebar sidebar-offcanvas-left">
  ''');
  buffer.write(_renderProperty_partial_search_sidebar_11(context0));
  if (context0.isParentExtension) {
    buffer.writeln();
    buffer.write('''  <h5>''');
    buffer.writeEscaped(context0.parent!.name);
    buffer.write(' ');
    buffer.writeEscaped(context0.parent!.kind.toString());
    buffer.write(''' on ''');
    buffer.write(context0.parentAsExtension.extendedElement.linkedName);
    buffer.write('''</h5>''');
  }
  if (!context0.isParentExtension) {
    buffer.writeln();
    buffer.write('''  <h5>''');
    buffer.writeEscaped(context0.parent!.name);
    buffer.write(' ');
    buffer.writeEscaped(context0.parent!.kind.toString());
    buffer.write('''</h5>''');
  }
  buffer.writeln();
  buffer.write('''  <div id="dartdoc-sidebar-left-content"></div>
</div><!--/.sidebar-offcanvas-->
<div id="dartdoc-sidebar-right" class="sidebar sidebar-offcanvas-right">
</div><!--/.sidebar-offcanvas-->
''');
  buffer.write(_renderProperty_partial_footer_12(context0));
  buffer.writeln();

  return buffer.toString();
}

String renderSearchPage(PackageTemplateData context0) {
  final buffer = StringBuffer();
  buffer.write(_renderError_partial_head_0(context0));
  buffer.writeln();
  buffer.write('''<div id="dartdoc-main-content" class="main-content">
</div>
<div id="dartdoc-sidebar-left" class="sidebar sidebar-offcanvas-left">
  ''');
  buffer.write(_renderError_partial_search_sidebar_1(context0));
  buffer.writeln();
  buffer.write('''  <h5 class="hidden-xs"><span class="package-name">''');
  buffer.writeEscaped(context0.self.name);
  buffer.write('''</span> <span class="package-kind">''');
  buffer.writeEscaped(context0.self.kind.toString());
  buffer.write('''</span></h5>
  ''');
  buffer.write(_renderError_partial_packages_2(context0));
  buffer.writeln();
  buffer.write('''</div>
<div id="dartdoc-sidebar-right" class="sidebar sidebar-offcanvas-right">
</div>
''');
  buffer.write(_renderError_partial_footer_3(context0));
  buffer.writeln();

  return buffer.toString();
}

String renderSidebarForContainer<T extends Documentable>(
  TemplateDataWithContainer<T> context0,
) {
  final buffer = StringBuffer();
  buffer.write('''<ol>''');
  var context1 = context0.container;
  buffer.writeln();
  if (context1.hasPublicConstructors) {
    buffer.writeln();
    buffer.write('''      <li class="section-title"><a href="''');
    buffer.write(context1.href);
    buffer.write('''#constructors">Constructors</a></li>''');
    var context2 = context1.publicConstructorsSorted;
    for (var context3 in context2) {
      buffer.writeln();
      buffer.write('''        <li><a''');
      if (context3.isDeprecated) {
        buffer.write(''' class="deprecated"''');
      }
      buffer.write(''' href="''');
      buffer.write(context3.href);
      buffer.write('''">''');
      buffer.writeEscaped(context3.shortName);
      buffer.write('''</a></li>''');
    }
  }
  buffer.writeln();
  if (context1.isEnum) {
    if (context1.hasPublicEnumValues) {
      buffer.writeln();
      buffer.write('''        <li class="section-title"><a href="''');
      buffer.write(context1.href);
      buffer.write('''#values">Values</a></li>''');
      var context4 = context1.publicEnumValues;
      for (var context5 in context4) {
        buffer.writeln();
        buffer.write('''          <li>''');
        buffer.write(context5.linkedName);
        buffer.write('''</li>''');
      }
    }
  }
  buffer.write('\n\n    ');
  if (context1.isInterface) {
    if (context1.hasAvailableInstanceFields) {
      buffer.writeln();
      buffer.write('''        <li class="section-title''');
      if (context1.publicInheritedInstanceFields) {
        buffer.write(''' inherited''');
      }
      buffer.write('''">
          <a href="''');
      buffer.write(context1.href);
      buffer.write('''#instance-properties">Properties</a>
        </li>''');
      var context6 = context1.availableInstanceFieldsSorted;
      for (var context7 in context6) {
        buffer.write('\n          ');
        buffer.write(
          _renderSidebarForContainer_partial_container_sidebar_item_0(context7),
        );
      }
    }
    buffer.writeln();
    if (context1.hasAvailableInstanceMethods) {
      buffer.writeln();
      buffer.write('''        <li class="section-title''');
      if (context1.publicInheritedInstanceMethods) {
        buffer.write(''' inherited''');
      }
      buffer.write('''"><a href="''');
      buffer.write(context1.href);
      buffer.write('''#instance-methods">Methods</a></li>''');
      var context8 = context1.availableInstanceMethodsSorted;
      for (var context9 in context8) {
        buffer.write('\n          ');
        buffer.write(
          _renderSidebarForContainer_partial_container_sidebar_item_1(context9),
        );
      }
    }
    buffer.writeln();
    if (context1.hasAvailableInstanceOperators) {
      buffer.writeln();
      buffer.write('''        <li class="section-title''');
      if (context1.publicInheritedInstanceOperators) {
        buffer.write(''' inherited''');
      }
      buffer.write('''"><a href="''');
      buffer.write(context1.href);
      buffer.write('''#operators">Operators</a></li>''');
      var context10 = context1.availableInstanceOperatorsSorted;
      for (var context11 in context10) {
        buffer.write('\n          ');
        buffer.write(
          _renderSidebarForContainer_partial_container_sidebar_item_1(
            context11,
          ),
        );
      }
    }
  }
  buffer.write('\n\n    ');
  if (context1.isExtension) {
    if (context1.hasAvailableInstanceFields) {
      buffer.writeln();
      buffer.write('''        <li class="section-title"> <a href="''');
      buffer.write(context1.href);
      buffer.write('''#instance-properties">Properties</a></li>''');
      var context12 = context1.availableInstanceFieldsSorted;
      for (var context13 in context12) {
        buffer.writeln();
        buffer.write('''          <li>''');
        buffer.write(context13.linkedName);
        buffer.write('''</li>''');
      }
    }
    buffer.writeln();
    if (context1.hasAvailableInstanceMethods) {
      buffer.writeln();
      buffer.write('''        <li class="section-title"><a href="''');
      buffer.write(context1.href);
      buffer.write('''#instance-methods">Methods</a></li>''');
      var context14 = context1.availableInstanceMethodsSorted;
      for (var context15 in context14) {
        buffer.writeln();
        buffer.write('''          <li>''');
        buffer.write(context15.linkedName);
        buffer.write('''</li>''');
      }
    }
    buffer.writeln();
    if (context1.hasAvailableInstanceOperators) {
      buffer.writeln();
      buffer.write('''        <li class="section-title"><a href="''');
      buffer.write(context1.href);
      buffer.write('''#operators">Operators</a></li>''');
      var context16 = context1.availableInstanceOperatorsSorted;
      for (var context17 in context16) {
        buffer.writeln();
        buffer.write('''          <li>''');
        buffer.write(context17.linkedName);
        buffer.write('''</li>''');
      }
    }
  }
  buffer.write('\n\n    ');
  if (context1.hasPublicVariableStaticFields) {
    buffer.writeln();
    buffer.write('''      <li class="section-title"><a href="''');
    buffer.write(context1.href);
    buffer.write('''#static-properties">Static properties</a></li>''');
    var context18 = context1.publicVariableStaticFieldsSorted;
    for (var context19 in context18) {
      buffer.writeln();
      buffer.write('''        <li>''');
      buffer.write(context19.linkedName);
      buffer.write('''</li>''');
    }
  }
  buffer.writeln();
  if (context1.hasPublicStaticMethods) {
    buffer.writeln();
    buffer.write('''      <li class="section-title"><a href="''');
    buffer.write(context1.href);
    buffer.write('''#static-methods">Static methods</a></li>''');
    var context20 = context1.publicStaticMethodsSorted;
    for (var context21 in context20) {
      buffer.writeln();
      buffer.write('''        <li>''');
      buffer.write(context21.linkedName);
      buffer.write('''</li>''');
    }
  }
  buffer.writeln();
  if (context1.hasPublicConstantFields) {
    buffer.writeln();
    buffer.write('''      <li class="section-title"><a href="''');
    buffer.write(context1.href);
    buffer.write('''#constants">Constants</a></li>''');
    var context22 = context1.publicConstantFieldsSorted;
    for (var context23 in context22) {
      buffer.writeln();
      buffer.write('''        <li>''');
      buffer.write(context23.linkedName);
      buffer.write('''</li>''');
    }
  }
  buffer.writeln();
  buffer.write('''</ol>
''');

  return buffer.toString();
}

String renderSidebarForLibrary<T extends Documentable>(
  TemplateDataWithLibrary<T> context0,
) {
  final buffer = StringBuffer();
  buffer.write('''<ol>''');
  var context1 = context0.library;
  if (context1.hasPublicClasses) {
    buffer.writeln();
    buffer.write('''      <li class="section-title"><a href="''');
    buffer.write(context1.href);
    buffer.write('''#classes">Classes</a></li>''');
    var context2 = context1.publicClassesSorted;
    for (var context3 in context2) {
      buffer.writeln();
      buffer.write('''        <li>''');
      buffer.write(context3.linkedName);
      buffer.write('''</li>''');
    }
  }
  buffer.writeln();
  if (context1.hasPublicEnums) {
    buffer.writeln();
    buffer.write('''      <li class="section-title"><a href="''');
    buffer.write(context1.href);
    buffer.write('''#enums">Enums</a></li>''');
    var context4 = context1.publicEnumsSorted;
    for (var context5 in context4) {
      buffer.writeln();
      buffer.write('''        <li>''');
      buffer.write(context5.linkedName);
      buffer.write('''</li>''');
    }
  }
  buffer.writeln();
  if (context1.hasPublicMixins) {
    buffer.writeln();
    buffer.write('''      <li class="section-title"><a href="''');
    buffer.write(context1.href);
    buffer.write('''#mixins">Mixins</a></li>''');
    var context6 = context1.publicMixinsSorted;
    for (var context7 in context6) {
      buffer.writeln();
      buffer.write('''        <li>''');
      buffer.write(context7.linkedName);
      buffer.write('''</li>''');
    }
  }
  buffer.writeln();
  if (context1.hasPublicExtensionTypes) {
    buffer.writeln();
    buffer.write('''      <li class="section-title"><a href="''');
    buffer.write(context1.href);
    buffer.write('''#extension-types">Extension Types</a></li>''');
    var context8 = context1.publicExtensionTypesSorted;
    for (var context9 in context8) {
      buffer.writeln();
      buffer.write('''        <li>''');
      buffer.write(context9.linkedName);
      buffer.write('''</li>''');
    }
  }
  buffer.writeln();
  if (context1.hasPublicConstants) {
    buffer.writeln();
    buffer.write('''      <li class="section-title"><a href="''');
    buffer.write(context1.href);
    buffer.write('''#constants">Constants</a></li>''');
    var context10 = context1.publicConstantsSorted;
    for (var context11 in context10) {
      buffer.writeln();
      buffer.write('''        <li>''');
      buffer.write(context11.linkedName);
      buffer.write('''</li>''');
    }
  }
  buffer.writeln();
  if (context1.hasPublicProperties) {
    buffer.writeln();
    buffer.write('''      <li class="section-title"><a href="''');
    buffer.write(context1.href);
    buffer.write('''#properties">Properties</a></li>''');
    var context12 = context1.publicPropertiesSorted;
    for (var context13 in context12) {
      buffer.writeln();
      buffer.write('''        <li>''');
      buffer.write(context13.linkedName);
      buffer.write('''</li>''');
    }
  }
  buffer.writeln();
  if (context1.hasPublicFunctions) {
    buffer.writeln();
    buffer.write('''      <li class="section-title"><a href="''');
    buffer.write(context1.href);
    buffer.write('''#functions">Functions</a></li>''');
    var context14 = context1.publicFunctionsSorted;
    for (var context15 in context14) {
      buffer.writeln();
      buffer.write('''        <li>''');
      buffer.write(context15.linkedName);
      buffer.write('''</li>''');
    }
  }
  buffer.writeln();
  if (context1.hasPublicTypedefs) {
    buffer.writeln();
    buffer.write('''      <li class="section-title"><a href="''');
    buffer.write(context1.href);
    buffer.write('''#typedefs">Typedefs</a></li>''');
    var context16 = context1.publicTypedefsSorted;
    for (var context17 in context16) {
      buffer.writeln();
      buffer.write('''        <li>''');
      buffer.write(context17.linkedName);
      buffer.write('''</li>''');
    }
  }
  buffer.writeln();
  if (context1.hasPublicExceptions) {
    buffer.writeln();
    buffer.write('''      <li class="section-title"><a href="''');
    buffer.write(context1.href);
    buffer.write('''#exceptions">Exceptions</a></li>''');
    var context18 = context1.publicExceptionsSorted;
    for (var context19 in context18) {
      buffer.writeln();
      buffer.write('''        <li>''');
      buffer.write(context19.linkedName);
      buffer.write('''</li>''');
    }
  }
  buffer.writeln();
  if (context1.hasPublicExtensions) {
    buffer.writeln();
    buffer.write('''      <li class="section-title"><a href="''');
    buffer.write(context1.href);
    buffer.write('''#extensions">Extensions</a></li>''');
    var context20 = context1.publicExtensionsSorted;
    for (var context21 in context20) {
      buffer.writeln();
      buffer.write('''        <li>''');
      buffer.write(context21.linkedName);
      buffer.write('''</li>''');
    }
  }
  buffer.writeln();
  buffer.write('''</ol>
''');

  return buffer.toString();
}

String renderTopLevelProperty(TopLevelPropertyTemplateData context0) {
  final buffer = StringBuffer();
  buffer.write(_renderTopLevelProperty_partial_head_0(context0));
  buffer.writeln();
  buffer.write('''  <div
      id="dartdoc-main-content"
      class="main-content"
      data-above-sidebar="''');
  buffer.writeEscaped(context0.aboveSidebarPath);
  buffer.write('''"
      data-below-sidebar="''');
  buffer.writeEscaped(context0.belowSidebarPath);
  buffer.write('''">''');
  var context1 = context0.self;
  buffer.writeln();
  buffer.write('''      <div>''');
  buffer.write(_renderTopLevelProperty_partial_source_link_1(context1));
  buffer.write('''<h1><span class="kind-top-level-property">''');
  buffer.write(context1.name);
  buffer.write('''</span> ''');
  buffer.writeEscaped(context1.kind.toString());
  buffer.write(' ');
  buffer.write(_renderTopLevelProperty_partial_tags_2(context1));
  buffer.write(' ');
  buffer.write(
    __renderCategory_partial_constant_6_partial_categorization_0(context1),
  );
  buffer.write('''</h1></div>
      ''');
  buffer.write(
    _renderTopLevelProperty_partial_deprecated_library_banner_4(context1),
  );
  buffer.writeln();
  if (!context1.hasGetterOrSetter) {
    buffer.writeln();
    buffer.write('''        <section class="multi-line-signature">
          ''');
    buffer.write(_renderTopLevelProperty_partial_annotations_5(context1));
    buffer.write('\n          ');
    buffer.write(context1.modelType.linkedName);
    buffer.write('\n          ');
    buffer.write(_renderTopLevelProperty_partial_name_summary_6(context1));
    buffer.write('\n          ');
    buffer.write(
      __renderCategory_partial_constant_6_partial_attributes_1(context1),
    );
    buffer.writeln();
    buffer.write('''        </section>
        ''');
    buffer.write(_renderTopLevelProperty_partial_documentation_8(context1));
    buffer.write('\n        ');
    buffer.write(_renderTopLevelProperty_partial_source_code_9(context1));
  }
  buffer.writeln();
  if (context1.hasExplicitGetter) {
    buffer.write('\n        ');
    buffer.write(_renderTopLevelProperty_partial_accessor_getter_10(context1));
  }
  buffer.writeln();
  if (context1.hasExplicitSetter) {
    buffer.write('\n        ');
    buffer.write(_renderTopLevelProperty_partial_accessor_setter_11(context1));
  }
  buffer.writeln();
  buffer.write('''  </div> <!-- /.main-content -->
  <div id="dartdoc-sidebar-left" class="sidebar sidebar-offcanvas-left">
    ''');
  buffer.write(_renderTopLevelProperty_partial_search_sidebar_12(context0));
  buffer.writeln();
  buffer.write('''    <h5>''');
  buffer.writeEscaped(context0.parent!.name);
  buffer.write(' ');
  buffer.writeEscaped(context0.parent!.kind.toString());
  buffer.write('''</h5>
    <div id="dartdoc-sidebar-left-content"></div>
  </div><!--/.sidebar-offcanvas-left-->
  <div id="dartdoc-sidebar-right" class="sidebar sidebar-offcanvas-right">
  </div><!--/.sidebar-offcanvas-->
''');
  buffer.write(_renderTopLevelProperty_partial_footer_13(context0));
  buffer.writeln();

  return buffer.toString();
}

String renderTypedef(TypedefTemplateData context0) {
  final buffer = StringBuffer();
  buffer.write(_renderTypedef_partial_head_0(context0));
  buffer.writeln();
  buffer.write('''  <div
      id="dartdoc-main-content"
      class="main-content"
      data-above-sidebar="''');
  buffer.writeEscaped(context0.aboveSidebarPath);
  buffer.write('''"
      data-below-sidebar="''');
  buffer.writeEscaped(context0.belowSidebarPath);
  buffer.write('''">''');
  var context1 = context0.self;
  buffer.writeln();
  buffer.write('''      <div>''');
  buffer.write(_renderTypedef_partial_source_link_1(context1));
  buffer.write('''<h1><span class="kind-typedef">''');
  buffer.write(context1.nameWithGenerics);
  buffer.write('''</span> ''');
  buffer.writeEscaped(context1.kind.toString());
  buffer.write(' ');
  buffer.write(_renderTypedef_partial_tags_2(context1));
  buffer.write(' ');
  buffer.write(
    ___renderCategory_partial_typedef_10_partial_type_2_partial_categorization_0(
      context1,
    ),
  );
  buffer.write('''</h1></div>''');
  buffer.write('\n    ');
  buffer.write(_renderTypedef_partial_deprecated_library_banner_4(context0));
  buffer.writeln();
  buffer.write('''    <section class="multi-line-signature">''');
  var context2 = context0.typeDef;
  buffer.write('\n        ');
  buffer.write(_renderTypedef_partial_typedef_multiline_5(context2));
  buffer.writeln();
  buffer.write('''    </section>
''');
  var context3 = context0.typeDef;
  buffer.write('\n    ');
  buffer.write(_renderTypedef_partial_documentation_6(context3));
  buffer.write('\n    ');
  buffer.write(_renderTypedef_partial_source_code_7(context3));
  buffer.writeln();
  buffer.write('''  </div> <!-- /.main-content -->
  <div id="dartdoc-sidebar-left" class="sidebar sidebar-offcanvas-left">
    ''');
  buffer.write(_renderTypedef_partial_search_sidebar_8(context0));
  buffer.writeln();
  buffer.write('''    <h5>''');
  buffer.writeEscaped(context0.parent!.name);
  buffer.write(' ');
  buffer.writeEscaped(context0.parent!.kind.toString());
  buffer.write('''</h5>
    <div id="dartdoc-sidebar-left-content"></div>
  </div><!--/.sidebar-offcanvas-left-->
  <div id="dartdoc-sidebar-right" class="sidebar sidebar-offcanvas-right">
  </div><!--/.sidebar-offcanvas-->
''');
  buffer.write(_renderTypedef_partial_footer_9(context0));
  buffer.writeln();

  return buffer.toString();
}

String _deduplicated__annotations(ModelElement context0) {
  final buffer = StringBuffer();
  if (context0.hasAnnotations) {
    buffer.writeln();
    buffer.write('''  <div>
    <ol class="annotation-list">''');
    var context1 = context0.annotations;
    for (var context2 in context1) {
      buffer.writeln();
      buffer.write('''        <li>''');
      buffer.write(context2.linkedNameWithParameters);
      buffer.write('''</li>''');
    }
    buffer.writeln();
    buffer.write('''    </ol>
  </div>''');
  }

  return buffer.toString();
}

String _deduplicated__attributes(HasLibrary context0) {
  final buffer = StringBuffer();
  if (context0.hasAttributes) {
    buffer.write('''<div class="features">''');
    buffer.write(context0.attributesAsString);
    buffer.write('''</div>''');
  }
  buffer.writeln();

  return buffer.toString();
}

String _deduplicated__available_extensions(InheritingContainer context0) {
  final buffer = StringBuffer();
  if (context0.hasPotentiallyApplicableExtensions) {
    buffer.writeln();
    buffer.write('''  <dt>Available extensions</dt>
  <dd><ul class="comma-separated clazz-relationships">''');
    var context1 = context0.potentiallyApplicableExtensionsSorted;
    for (var context2 in context1) {
      buffer.writeln();
      buffer.write('''      <li>''');
      buffer.write(context2.linkedName);
      buffer.write('''</li>''');
    }
    buffer.writeln();
    buffer.write('''  </ul></dd>''');
  }

  return buffer.toString();
}

String _deduplicated__categorization(ModelElement context0) {
  final buffer = StringBuffer();
  if (context0.hasCategoryNames) {
    var context1 = context0.displayedCategories;
    for (var context2 in context1) {
      buffer.write('\n    ');
      buffer.write(context2.categoryLabel);
    }
  }
  buffer.writeln();

  return buffer.toString();
}

String _deduplicated__constructors(Constructable context0) {
  final buffer = StringBuffer();
  if (context0.hasPublicConstructors) {
    buffer.writeln();
    buffer.write('''  <section class="summary offset-anchor" id="constructors">
    <h2>Constructors</h2>
    <dl class="constructor-summary-list">''');
    var context1 = context0.publicConstructorsSorted;
    for (var context2 in context1) {
      buffer.writeln();
      buffer.write('''        <dt id="''');
      buffer.writeEscaped(context2.htmlId);
      buffer.write('''" class="callable">
          <span class="name">''');
      buffer.write(context2.linkedName);
      buffer.write('''</span><span class="signature">(''');
      buffer.write(context2.linkedParams);
      buffer.write(''')</span>
        </dt>
        <dd>
          ''');
      buffer.write(context2.oneLineDoc);
      if (context2.isConst) {
        buffer.writeln();
        buffer.write(
          '''            <div class="constructor-modifier features">const</div>''',
        );
      }
      if (context2.isFactory) {
        buffer.writeln();
        buffer.write(
          '''            <div class="constructor-modifier features">factory</div>''',
        );
      }
      buffer.writeln();
      buffer.write('''        </dd>''');
    }
    buffer.writeln();
    buffer.write('''    </dl>
  </section>''');
  }

  return buffer.toString();
}

String _deduplicated__container_annotations(Container context0) {
  final buffer = StringBuffer();
  if (context0.hasAnnotations) {
    buffer.writeln();
    buffer.write('''  <dt>Annotations</dt>
  <dd>
    <ul class="annotation-list ''');
    buffer.writeEscaped(context0.relationshipsClass);
    buffer.write('''">''');
    var context1 = context0.annotations;
    for (var context2 in context1) {
      buffer.writeln();
      buffer.write('''        <li>''');
      buffer.write(context2.linkedNameWithParameters);
      buffer.write('''</li>''');
    }
    buffer.writeln();
    buffer.write('''    </ul>
  </dd>''');
  }
  buffer.write('\n\n');

  return buffer.toString();
}

String _deduplicated__documentation(Warnable context0) {
  final buffer = StringBuffer();
  if (context0.hasDocumentation) {
    buffer.writeln();
    buffer.write('''<section class="desc markdown">
  ''');
    buffer.write(context0.documentationAsHtml);
    buffer.writeln();
    buffer.write('''</section>''');
  }
  if (context0.hasInheritedDocumentation) {
    buffer.writeln();
    buffer.write('''<p class="inherited-documentation">
  Documentation inherited from ''');
    var context1 = context0.inheritedDocumentationFrom;
    for (var context2 in context1) {
      buffer.write('''<span>''');
      buffer.write(context2.linkedQualifiedName);
      buffer.write('''</span>''');
    }
    buffer.write('''.
</p>''');
  }
  buffer.writeln();

  return buffer.toString();
}

String _deduplicated__footer(TemplateDataBase context0) {
  final buffer = StringBuffer();
  buffer.write('''</main>
<footer>
  <span class="no-break">
    ''');
  buffer.writeEscaped(context0.defaultPackage.name);
  if (context0.hasFooterVersion) {
    buffer.write('\n      ');
    buffer.writeEscaped(context0.defaultPackage.version);
  }
  buffer.writeln();
  buffer.write('''  </span>
  ''');
  buffer.write(context0.customInnerFooter);
  buffer.writeln();
  buffer.write('''</footer>
''');
  buffer.writeln();
  buffer.writeln();
  buffer.write('''<script src="''');
  if (!context0.useBaseHref) {
    buffer.write('''%%__HTMLBASE_dartdoc_internal__%%''');
  }
  buffer.write('''static-assets/highlight.pack.js?v1" defer></script>
<script src="''');
  if (!context0.useBaseHref) {
    buffer.write('''%%__HTMLBASE_dartdoc_internal__%%''');
  }
  buffer.write('''static-assets/docs.dart.js" defer></script>
''');
  buffer.write(context0.customFooter);
  buffer.writeln();
  buffer.write('''</body>
</html>
''');

  return buffer.toString();
}

String _deduplicated__head(TemplateDataBase context0) {
  final buffer = StringBuffer();
  buffer.write('''<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta http-equiv="X-UA-Compatible" content="IE=edge">
  <meta name="viewport" content="width=device-width, height=device-height, initial-scale=1, user-scalable=no">
  <meta name="description" content="''');
  buffer.writeEscaped(context0.metaDescription);
  buffer.write('''">
  <title>''');
  buffer.writeEscaped(context0.title);
  buffer.write('''</title>''');
  var context1 = context0.relCanonicalPrefix;
  if (context1 != null) {
    buffer.writeln();
    buffer.write('''  <link rel="canonical" href="''');
    buffer.write(context0.relCanonicalPrefix);
    buffer.write('''/''');
    buffer.write(context0.bareHref);
    buffer.write('''">''');
  }
  buffer.writeln();
  if (context0.useBaseHref) {
    var context2 = context0.htmlBase;
    buffer.writeln();
    buffer.write(
      '''  <!-- required because all the links are pseudo-absolute -->
  <base href="''',
    );
    buffer.write(context0.htmlBase);
    buffer.write('''">''');
  }
  buffer.write('\n\n  ');
  buffer.writeln();
  buffer.write('''  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Roboto+Mono:ital,wght@0,300;0,400;0,500;0,700;1,400&display=swap" rel="stylesheet">
  ''');
  buffer.writeln();
  buffer.write('''  <link rel="stylesheet" href="''');
  if (!context0.useBaseHref) {
    buffer.write('''%%__HTMLBASE_dartdoc_internal__%%''');
  }
  buffer.write('''static-assets/github.css?v1">
  <link rel="stylesheet" href="''');
  if (!context0.useBaseHref) {
    buffer.write('''%%__HTMLBASE_dartdoc_internal__%%''');
  }
  buffer.write('''static-assets/styles.css?v2">
  <link rel="icon" href="''');
  if (!context0.useBaseHref) {
    buffer.write('''%%__HTMLBASE_dartdoc_internal__%%''');
  }
  buffer.write('''static-assets/favicon.png?v1">
  ''');
  buffer.write(context0.customHeader);
  buffer.writeln();
  buffer.write('''</head>
''');
  buffer.writeln();
  buffer.write('''<body data-base-href="''');
  buffer.write(context0.htmlBase);
  buffer.write('''" data-using-base-href="''');
  buffer.write(context0.useBaseHref.toString());
  buffer.write('''" class="light-theme">
<script>try{let t;try{t=localStorage.getItem(\'colorTheme\');}catch(_){}if(t?t===\'true\':matchMedia(\'(prefers-color-scheme: dark)\').matches)document.body.classList.replace(\'light-theme\',\'dark-theme\');}catch(_){}</script>
<div id="overlay-under-drawer"></div>
<header id="title">
  ''');
  buffer.writeln();
  buffer.write('''  <span id="sidenav-left-toggle" role="button" tabindex="0" aria-label="Toggle navigation"><svg class="dartdoc-icon" viewBox="0 -960 960 960" width="1em" height="1em" fill="currentColor" aria-hidden="true"><path d="M120-240v-80h720v80H120Zm0-200v-80h720v80H120Zm0-200v-80h720v80H120Z"/></svg></span>
  <ol class="breadcrumbs gt-separated dark hidden-xs">''');
  var context3 = context0.navLinks;
  for (var context4 in context3) {
    buffer.writeln();
    buffer.write('''    <li><a href="''');
    buffer.write(context4.href);
    buffer.write('''">''');
    buffer.writeEscaped(context4.breadcrumbName);
    buffer.write('''</a></li>''');
  }
  var context5 = context0.navLinksWithGenerics;
  for (var context6 in context5) {
    buffer.writeln();
    buffer.write('''    <li><a href="''');
    buffer.write(context6.href);
    buffer.write('''">''');
    buffer.writeEscaped(context6.breadcrumbName);
    if (context6.hasGenericParameters) {
      buffer.write('''<span class="signature">''');
      buffer.write(context6.genericParameters);
      buffer.write('''</span>''');
    }
    buffer.write('''</a></li>''');
  }
  if (!context0.hasHomepage) {
    buffer.writeln();
    buffer.write('''    <li class="self-crumb">''');
    buffer.write(context0.layoutTitle);
    buffer.write('''</li>''');
  }
  if (context0.hasHomepage) {
    buffer.writeln();
    buffer.write('''    <li><a href="''');
    buffer.write(context0.homepage);
    buffer.write('''">''');
    buffer.write(context0.layoutTitle);
    buffer.write('''</a></li>''');
  }
  buffer.writeln();
  buffer.write('''  </ol>
  <div class="self-name">''');
  buffer.writeEscaped(context0.self.name);
  buffer.write('''</div>
  <form class="search navbar-right" role="search">
    <div class="tt-wrapper"><input type="text" id="search-box" autocomplete="off" class="form-control typeahead tt-input" placeholder="Search API Docs" aria-label="Search API Docs" spellcheck="false"></div>
  </form>
  <button class="toggle" id="theme-button" title="Toggle between light and dark mode" aria-label="Light and dark mode toggle">
    <svg class="dartdoc-icon" id="dark-theme-button" viewBox="0 -960 960 960" width="1em" height="1em" fill="currentColor" aria-hidden="true"><path d="M480-120q-150 0-255-105T120-480q0-150 105-255t255-105q14 0 27.5 1t26.5 3q-41 29-65.5 75.5T444-660q0 90 63 153t153 63q55 0 101-24.5t75-65.5q2 13 3 26.5t1 27.5q0 150-105 255T480-120Zm0-80q88 0 158-48.5T740-375q-20 5-40 8t-40 3q-123 0-209.5-86.5T364-660q0-20 3-40t8-40q-78 32-126.5 102T200-480q0 116 82 198t198 82Zm-10-270Z"/></svg>
    <svg class="dartdoc-icon" id="light-theme-button" viewBox="0 -960 960 960" width="1em" height="1em" fill="currentColor" aria-hidden="true"><path d="M480-360q50 0 85-35t35-85q0-50-35-85t-85-35q-50 0-85 35t-35 85q0 50 35 85t85 35Zm0 80q-83 0-141.5-58.5T280-480q0-83 58.5-141.5T480-680q83 0 141.5 58.5T680-480q0 83-58.5 141.5T480-280ZM200-440H40v-80h160v80Zm720 0H760v-80h160v80ZM440-760v-160h80v160h-80Zm0 720v-160h80v160h-80ZM256-650l-101-97 57-59 96 100-52 56Zm492 496-97-101 53-55 101 97-57 59Zm-98-550 97-101 59 57-100 96-56-52ZM154-212l101-97 55 53-97 101-59-57Zm326-268Z"/></svg>
  </button>
</header>
<main>''');

  return buffer.toString();
}

String _deduplicated__instance_fields(Container context0) {
  final buffer = StringBuffer();
  if (context0.hasAvailableInstanceFields) {
    buffer.writeln();
    buffer.write('''  <section
      class="summary offset-anchor''');
    if (context0.publicInheritedInstanceFields) {
      buffer.write(''' inherited''');
    }
    buffer.write('''"
      id="instance-properties">
    <h2>Properties</h2>
    <dl class="properties">''');
    var context1 = context0.availableInstanceFieldsSorted;
    for (var context2 in context1) {
      buffer.write('\n        ');
      buffer.write(
        __renderClass_partial_instance_fields_12_partial_property_0(context2),
      );
    }
    buffer.writeln();
    buffer.write('''    </dl>
  </section>''');
  }
  buffer.writeln();

  return buffer.toString();
}

String _deduplicated__instance_methods(Container context0) {
  final buffer = StringBuffer();
  if (context0.hasAvailableInstanceMethods) {
    buffer.writeln();
    buffer.write('''  <section
      class="summary offset-anchor''');
    if (context0.publicInheritedInstanceMethods) {
      buffer.write(''' inherited''');
    }
    buffer.write('''"
      id="instance-methods">
    <h2>Methods</h2>
    <dl class="callables">''');
    var context1 = context0.availableInstanceMethodsSorted;
    for (var context2 in context1) {
      buffer.write('\n        ');
      buffer.write(
        __renderClass_partial_instance_methods_13_partial_callable_0(context2),
      );
    }
    buffer.writeln();
    buffer.write('''    </dl>
  </section>''');
  }

  return buffer.toString();
}

String _deduplicated__instance_operators(Container context0) {
  final buffer = StringBuffer();
  if (context0.hasAvailableInstanceOperators) {
    buffer.writeln();
    buffer.write('''  <section
      class="summary offset-anchor''');
    if (context0.publicInheritedInstanceOperators) {
      buffer.write(''' inherited''');
    }
    buffer.write('''"
      id="operators">
    <h2>Operators</h2>
    <dl class="callables">''');
    var context1 = context0.availableInstanceOperatorsSorted;
    for (var context2 in context1) {
      buffer.write('\n        ');
      buffer.write(
        __renderClass_partial_instance_methods_13_partial_callable_0(context2),
      );
    }
    buffer.writeln();
    buffer.write('''    </dl>
  </section>''');
  }

  return buffer.toString();
}

String _deduplicated__interfaces(InheritingContainer context0) {
  final buffer = StringBuffer();
  if (context0.hasPublicInterfaces) {
    buffer.writeln();
    buffer.write('''  <dt>Implemented types</dt>
  <dd>
    <ul class="comma-separated ''');
    buffer.writeEscaped(context0.relationshipsClass);
    buffer.write('''">''');
    var context1 = context0.publicInterfaces;
    for (var context2 in context1) {
      buffer.writeln();
      buffer.write('''        <li>''');
      buffer.write(context2.linkedName);
      buffer.write('''</li>''');
    }
    buffer.writeln();
    buffer.write('''    </ul>
  </dd>''');
  }

  return buffer.toString();
}

String _deduplicated__name_summary(ModelElement context0) {
  final buffer = StringBuffer();
  if (context0.isConst) {
    buffer.write('''const ''');
  }
  buffer.write('''<span class="name ''');
  if (context0.isDeprecated) {
    buffer.write('''deprecated''');
  }
  buffer.write('''">''');
  buffer.writeEscaped(context0.name);
  buffer.write('''</span>''');

  return buffer.toString();
}

String _deduplicated__packages(TemplateDataBase context0) {
  final buffer = StringBuffer();
  buffer.write('''<ol>''');
  var context1 = context0.localPackages;
  for (var context2 in context1) {
    if (context2.isFirstPackage) {
      if (context2.hasDocumentedCategories) {
        buffer.writeln();
        buffer.write('''      <li class="section-title">Topics</li>''');
        var context3 = context2.documentedCategoriesSorted;
        for (var context4 in context3) {
          buffer.writeln();
          buffer.write('''        <li>''');
          buffer.write(context4.linkedName);
          buffer.write('''</li>''');
        }
      }
      buffer.writeln();
      buffer.write('''      <li class="section-title">Libraries</li>''');
    }
    if (!context2.isFirstPackage) {
      buffer.writeln();
      buffer.write('''      <li class="section-title">''');
      buffer.writeEscaped(context2.name);
      buffer.write('''</li>''');
    }
    var context5 = context2.defaultCategory;
    var context6 = context5.publicLibrariesSorted;
    for (var context7 in context6) {
      buffer.writeln();
      buffer.write('''      <li>''');
      buffer.write(context7.linkedName);
      buffer.write('''</li>''');
    }
    var context8 = context2.categoriesWithPublicLibraries;
    for (var context9 in context8) {
      buffer.writeln();
      buffer.write('''      <li class="section-subtitle">''');
      buffer.writeEscaped(context9.name);
      buffer.write('''</li>''');
      var context10 = context9.externalItems;
      for (var context11 in context10) {
        buffer.writeln();
        buffer.write('''        <li class="section-subitem">
          <a href="''');
        buffer.writeEscaped(context11.url);
        buffer.write('''" target="_blank">
            ''');
        buffer.writeEscaped(context11.name);
        buffer.writeln();
        buffer.write('''            <svg class="dartdoc-icon" viewBox="0 -960 960 960" width="1em" height="1em" fill="currentColor" aria-hidden="true"><path d="M200-120q-33 0-56.5-23.5T120-200v-560q0-33 23.5-56.5T200-840h280v80H200v560h560v-280h80v280q0 33-23.5 56.5T760-120H200Zm188-212-56-56 372-372H560v-80h280v280h-80v-144L388-332Z"/></svg>
          </a>
        </li>''');
      }
      var context12 = context9.publicLibrariesSorted;
      for (var context13 in context12) {
        buffer.writeln();
        buffer.write('''        <li class="section-subitem">''');
        buffer.write(context13.linkedName);
        buffer.write('''</li>''');
      }
    }
  }
  buffer.writeln();
  buffer.write('''</ol>
''');

  return buffer.toString();
}

String _deduplicated__search_sidebar(TemplateDataBase context0) {
  final buffer = StringBuffer();
  buffer.write('''<!-- The search input and breadcrumbs below are only responsively visible at low resolutions. -->
<header id="header-search-sidebar" class="hidden-l">
  <form class="search-sidebar" role="search">
    <div class="tt-wrapper"><input type="text" id="search-sidebar" autocomplete="off" class="form-control typeahead tt-input" placeholder="Search API Docs" aria-label="Search API Docs" spellcheck="false"></div>
  </form>
</header>
<ol class="breadcrumbs gt-separated dark hidden-l" id="sidebar-nav">''');
  var context1 = context0.navLinks;
  for (var context2 in context1) {
    buffer.writeln();
    buffer.write('''    <li><a href="''');
    buffer.write(context2.href);
    buffer.write('''">''');
    buffer.writeEscaped(context2.name);
    buffer.write('''</a></li>''');
  }
  var context3 = context0.navLinksWithGenerics;
  for (var context4 in context3) {
    buffer.writeln();
    buffer.write('''    <li><a href="''');
    buffer.write(context4.href);
    buffer.write('''">''');
    buffer.writeEscaped(context4.name);
    if (context4.hasGenericParameters) {
      buffer.write('''<span class="signature">''');
      buffer.write(context4.genericParameters);
      buffer.write('''</span>''');
    }
    buffer.write('''</a></li>''');
  }
  if (!context0.hasHomepage) {
    buffer.writeln();
    buffer.write('''    <li class="self-crumb">''');
    buffer.write(context0.layoutTitle);
    buffer.write('''</li>''');
  }
  if (context0.hasHomepage) {
    buffer.writeln();
    buffer.write('''    <li><a href="''');
    buffer.write(context0.homepage);
    buffer.write('''">''');
    buffer.write(context0.layoutTitle);
    buffer.write('''</a></li>''');
  }
  buffer.writeln();
  buffer.write('''</ol>
''');

  return buffer.toString();
}

String _deduplicated__source_code(ModelElement context0) {
  final buffer = StringBuffer();
  if (context0.hasSourceCode) {
    buffer.writeln();
    buffer.write('''<section class="summary source-code" id="source">
  <h2><span>Implementation</span></h2>
  <pre class="language-dart"><code class="language-dart">''');
    buffer.write(context0.sourceCode);
    buffer.write('''</code></pre>
</section>''');
  }
  buffer.writeln();

  return buffer.toString();
}

String _deduplicated__source_link(ModelElement context0) {
  final buffer = StringBuffer();
  if (context0.hasSourceHref) {
    buffer.writeln();
    buffer.write(
      '''  <div id="external-links" class="btn-group"><a title="View source code" class="source-link" href="''',
    );
    buffer.write(context0.sourceHref);
    buffer.write(
      '''"><svg class="dartdoc-icon" viewBox="0 -960 960 960" width="1em" height="1em" fill="currentColor" aria-hidden="true"><path d="M320-240h320v-80H320v80Zm0-160h320v-80H320v80ZM240-80q-33 0-56.5-23.5T160-160v-640q0-33 23.5-56.5T240-880h320l240 240v480q0 33-23.5 56.5T720-80H240Zm280-520v-200H240v640h480v-440H520ZM240-800v200-200 640-640Z"/></svg></a></div>''',
    );
  }
  buffer.writeln();

  return buffer.toString();
}

String _deduplicated__static_constants(Container context0) {
  final buffer = StringBuffer();
  buffer.writeln();
  if (context0.hasPublicConstantFields) {
    buffer.writeln();
    buffer.write('''  <section class="summary offset-anchor" id="constants">
    <h2>Constants</h2>
    <dl class="properties">''');
    var context1 = context0.publicConstantFieldsSorted;
    for (var context2 in context1) {
      buffer.write('\n        ');
      buffer.write(
        __renderClass_partial_static_constants_17_partial_constant_0(context2),
      );
    }
    buffer.writeln();
    buffer.write('''    </dl>
  </section>''');
  }

  return buffer.toString();
}

String _deduplicated__static_methods(Container context0) {
  final buffer = StringBuffer();
  if (context0.hasPublicStaticMethods) {
    buffer.writeln();
    buffer.write(
      '''  <section class="summary offset-anchor" id="static-methods">
    <h2>Static Methods</h2>
    <dl class="callables">''',
    );
    var context1 = context0.publicStaticMethodsSorted;
    for (var context2 in context1) {
      buffer.write('\n        ');
      buffer.write(
        __renderClass_partial_instance_methods_13_partial_callable_0(context2),
      );
    }
    buffer.writeln();
    buffer.write('''    </dl>
  </section>''');
  }

  return buffer.toString();
}

String _deduplicated__static_properties(Container context0) {
  final buffer = StringBuffer();
  if (context0.hasPublicVariableStaticFields) {
    buffer.writeln();
    buffer.write(
      '''  <section class="summary offset-anchor" id="static-properties">
    <h2>Static Properties</h2>
    <dl class="properties">''',
    );
    var context1 = context0.publicVariableStaticFieldsSorted;
    for (var context2 in context1) {
      buffer.write('\n        ');
      buffer.write(
        __renderClass_partial_instance_fields_12_partial_property_0(context2),
      );
    }
    buffer.writeln();
    buffer.write('''    </dl>
  </section>''');
  }

  return buffer.toString();
}

String _deduplicated__super_chain(InheritingContainer context0) {
  final buffer = StringBuffer();
  if (context0.hasPublicSuperChainReversed) {
    buffer.writeln();
    buffer.write('''  <dt>Inheritance</dt>
  <dd>
    <ul class="gt-separated dark ''');
    buffer.writeEscaped(context0.relationshipsClass);
    buffer.write('''">
      <li>''');
    buffer.write(context0.linkedObjectType);
    buffer.write('''</li>''');
    var context1 = context0.publicSuperChainReversed;
    for (var context2 in context1) {
      buffer.writeln();
      buffer.write('''        <li>''');
      buffer.write(context2.linkedName);
      buffer.write('''</li>''');
    }
    buffer.writeln();
    buffer.write('''      <li>''');
    buffer.write(context0.name);
    buffer.write('''</li>
    </ul>
  </dd>''');
  }
  buffer.writeln();

  return buffer.toString();
}

String _deduplicated__tags(ModelElement context0) {
  final buffer = StringBuffer();
  if (context0.hasTags) {
    var context1 = context0.tags;
    for (var context2 in context1) {
      buffer.write('\n    ');
      buffer.write(context2.label);
    }
  }
  buffer.writeln();

  return buffer.toString();
}

String _renderCategory_partial_callable_8(ModelFunctionTyped context2) {
  final buffer = StringBuffer();
  buffer.write('''<dt id="''');
  buffer.writeEscaped(context2.htmlId);
  buffer.write('''" class="callable''');
  if (context2.isInherited) {
    buffer.write(''' inherited''');
  }
  buffer.write('''">
  <span class="name''');
  if (context2.isDeprecated) {
    buffer.write(''' deprecated''');
  }
  buffer.write('''">''');
  buffer.write(context2.linkedName);
  buffer.write('''</span>''');
  buffer.write(context2.linkedGenericParameters);
  buffer.write('''<span class="signature">(<wbr>''');
  buffer.write(context2.linkedParamsNoMetadata);
  buffer.write(''')
    <span class="returntype parameter">&#8594; ''');
  buffer.write(context2.modelType.returnType.linkedName);
  buffer.write('''</span>
  </span>
  ''');
  buffer.write(
    __renderCategory_partial_callable_8_partial_categorization_0(context2),
  );
  buffer.writeln();
  buffer.write('''</dt>
<dd''');
  if (context2.isInherited) {
    buffer.write(''' class="inherited"''');
  }
  buffer.write('''>''');
  if (context2.isProvidedByExtension) {
    var context3 = context2.enclosingExtension;
    buffer.writeln();
    buffer.write('''      <p class="from-extension">
        <span>Available on ''');
    buffer.write(context3.extendedElement.linkedName);
    buffer.write(''',
        provided by the ''');
    buffer.write(context3.linkedName);
    buffer.write(''' extension</span>
      </p>''');
  }
  buffer.write('\n  ');
  buffer.write(context2.oneLineDoc);
  buffer.write('\n  ');
  buffer.write(
    __renderCategory_partial_callable_8_partial_attributes_1(context2),
  );
  buffer.writeln();
  buffer.write('''</dd>
''');

  return buffer.toString();
}

String _renderCategory_partial_constant_6(TopLevelVariable context2) {
  final buffer = StringBuffer();
  buffer.write('''<dt id="''');
  buffer.writeEscaped(context2.htmlId);
  buffer.write('''" class="constant">''');
  if (context2.isEnumValue) {
    buffer.writeln();
    buffer.write('''    <span class="name ''');
    if (context2.isDeprecated) {
      buffer.write('''deprecated''');
    }
    buffer.write('''">''');
    buffer.write(context2.name);
    buffer.write('''</span>''');
  }
  if (!context2.isEnumValue) {
    buffer.writeln();
    buffer.write('''    <span class="name ''');
    if (context2.isDeprecated) {
      buffer.write('''deprecated''');
    }
    buffer.write('''">''');
    buffer.write(context2.linkedName);
    buffer.write('''</span>''');
  }
  buffer.writeln();
  buffer.write('''  <span class="signature">&#8594; const ''');
  buffer.write(context2.modelType.linkedName);
  buffer.write('''</span>
  ''');
  buffer.write(
    __renderCategory_partial_constant_6_partial_categorization_0(context2),
  );
  buffer.writeln();
  buffer.write('''</dt>
<dd>
  ''');
  buffer.write(context2.oneLineDoc);
  buffer.write('\n  ');
  buffer.write(
    __renderCategory_partial_constant_6_partial_attributes_1(context2),
  );
  if (context2.hasConstantValueForDisplay) {
    buffer.writeln();
    buffer.write('''    <div>
      <span class="signature"><code>''');
    buffer.write(context2.constantValueTruncated);
    buffer.write('''</code></span>
    </div>''');
  }
  buffer.writeln();
  buffer.write('''</dd>
''');

  return buffer.toString();
}

String _renderCategory_partial_container_3(Container context2) {
  final buffer = StringBuffer();
  buffer.write('''<dt id="''');
  buffer.writeEscaped(context2.htmlId);
  buffer.write('''">
  <span class="name ''');
  if (context2.isDeprecated) {
    buffer.write('''deprecated''');
  }
  buffer.write('''">''');
  buffer.write(context2.linkedName);
  buffer.write(context2.linkedGenericParameters);
  buffer.write('''</span> ''');
  buffer.write(
    __renderCategory_partial_container_3_partial_categorization_0(context2),
  );
  buffer.writeln();
  buffer.write('''</dt>
<dd>
  ''');
  buffer.write(context2.oneLineDoc);
  buffer.writeln();
  buffer.write('''</dd>
''');

  return buffer.toString();
}

String _renderCategory_partial_documentation_1(Category context1) =>
    _deduplicated__documentation(context1);

String _renderCategory_partial_extension_5(Extension context2) {
  final buffer = StringBuffer();
  buffer.write('''<dt id="''');
  buffer.writeEscaped(context2.htmlId);
  buffer.write('''">
  <span class="name ''');
  if (context2.isDeprecated) {
    buffer.write('''deprecated''');
  }
  buffer.write('''">''');
  buffer.write(context2.linkedName);
  buffer.write('''</span>
  on ''');
  buffer.write(context2.extendedElement.linkedName);
  buffer.write('\n  ');
  buffer.write(
    __renderCategory_partial_container_3_partial_categorization_0(context2),
  );
  buffer.writeln();
  buffer.write('''</dt>
<dd>
  ''');
  buffer.write(context2.oneLineDoc);
  buffer.writeln();
  buffer.write('''</dd>
''');

  return buffer.toString();
}

String _renderCategory_partial_footer_15(CategoryTemplateData context0) =>
    _deduplicated__footer(context0);

String _renderCategory_partial_head_0(CategoryTemplateData context0) =>
    _deduplicated__head(context0);

String _renderCategory_partial_library_2(Library context2) {
  final buffer = StringBuffer();
  buffer.write('''<dt id="''');
  buffer.writeEscaped(context2.htmlId);
  buffer.write('''">
  <span class="name">''');
  buffer.write(context2.linkedName);
  buffer.write('''</span> ''');
  buffer.write(
    __renderCategory_partial_library_2_partial_categorization_0(context2),
  );
  buffer.writeln();
  buffer.write('''</dt>
<dd>''');
  if (context2.isDocumented) {
    buffer.write(context2.oneLineDoc);
  }
  buffer.writeln();
  buffer.write('''</dd>
''');

  return buffer.toString();
}

String _renderCategory_partial_packages_13(CategoryTemplateData context0) =>
    _deduplicated__packages(context0);

String _renderCategory_partial_property_7(TopLevelVariable context2) {
  final buffer = StringBuffer();
  buffer.write('''<dt id="''');
  buffer.writeEscaped(context2.htmlId);
  buffer.write('''" class="property''');
  if (context2.isInherited) {
    buffer.write(''' inherited''');
  }
  buffer.write('''">
  <span class="name">''');
  buffer.write(context2.linkedName);
  buffer.write('''</span>
  <span class="signature">''');
  buffer.write(context2.arrow);
  buffer.write(' ');
  buffer.write(context2.modelType.linkedName);
  buffer.write('''</span>
  ''');
  buffer.write(
    __renderCategory_partial_constant_6_partial_categorization_0(context2),
  );
  buffer.writeln();
  buffer.write('''</dt>
<dd''');
  if (context2.isInherited) {
    buffer.write(''' class="inherited"''');
  }
  buffer.write('''>''');
  if (context2.isProvidedByExtension) {
    var context3 = context2.enclosingExtension;
    buffer.writeln();
    buffer.write('''      <p class="from-extension">
        <span>Available on ''');
    buffer.write(context3.extendedElement.linkedName);
    buffer.write(''',
        provided by the ''');
    buffer.write(context3.linkedName);
    buffer.write(''' extension</span>
      </p>''');
  }
  buffer.write('\n  ');
  buffer.write(context2.oneLineDoc);
  buffer.write('\n  ');
  buffer.write(
    __renderCategory_partial_constant_6_partial_attributes_1(context2),
  );
  buffer.writeln();
  buffer.write('''</dd>
''');

  return buffer.toString();
}

String _renderCategory_partial_search_sidebar_12(
  CategoryTemplateData context0,
) => _deduplicated__search_sidebar(context0);

String _renderCategory_partial_sidebar_for_category_14(
  CategoryTemplateData context0,
) {
  final buffer = StringBuffer();
  buffer.write('''<ol>''');
  var context1 = context0.self;
  if (context1.hasPublicLibraries) {
    buffer.writeln();
    buffer.write('''    <li class="section-title"><a href="''');
    buffer.write(context0.self.href);
    buffer.write('''#libraries">Libraries</a></li>''');
    var context2 = context0.self;
    var context3 = context2.publicLibrariesSorted;
    for (var context4 in context3) {
      buffer.writeln();
      buffer.write('''      <li>''');
      buffer.write(context4.linkedName);
      buffer.write('''</li>''');
    }
  }
  buffer.writeln();
  var context5 = context0.self;
  if (context5.hasPublicClasses) {
    buffer.writeln();
    buffer.write('''    <li class="section-title"><a href="''');
    buffer.write(context0.self.href);
    buffer.write('''#classes">Classes</a></li>''');
    var context6 = context0.self;
    var context7 = context6.publicClassesSorted;
    for (var context8 in context7) {
      buffer.writeln();
      buffer.write('''      <li>''');
      buffer.write(context8.linkedName);
      buffer.write('''</li>''');
    }
  }
  buffer.writeln();
  var context9 = context0.self;
  if (context9.hasPublicEnums) {
    buffer.writeln();
    buffer.write('''    <li class="section-title"><a href="''');
    buffer.write(context0.self.href);
    buffer.write('''#enums">Enums</a></li>''');
    var context10 = context0.self;
    var context11 = context10.publicEnumsSorted;
    for (var context12 in context11) {
      buffer.writeln();
      buffer.write('''      <li>''');
      buffer.write(context12.linkedName);
      buffer.write('''</li>''');
    }
  }
  buffer.writeln();
  var context13 = context0.self;
  if (context13.hasPublicMixins) {
    buffer.writeln();
    buffer.write('''    <li class="section-title"><a href="''');
    buffer.write(context0.self.href);
    buffer.write('''#mixins">Mixins</a></li>''');
    var context14 = context0.self;
    var context15 = context14.publicMixinsSorted;
    for (var context16 in context15) {
      buffer.writeln();
      buffer.write('''      <li>''');
      buffer.write(context16.linkedName);
      buffer.write('''</li>''');
    }
  }
  buffer.writeln();
  var context17 = context0.self;
  if (context17.hasPublicExtensionTypes) {
    buffer.writeln();
    buffer.write('''    <li class="section-title"><a href="''');
    buffer.write(context0.self.href);
    buffer.write('''#extension-types">Extension Types</a></li>''');
    var context18 = context0.self;
    var context19 = context18.publicExtensionTypesSorted;
    for (var context20 in context19) {
      buffer.writeln();
      buffer.write('''      <li>''');
      buffer.write(context20.linkedName);
      buffer.write('''</li>''');
    }
  }
  buffer.writeln();
  var context21 = context0.self;
  if (context21.hasPublicConstants) {
    buffer.writeln();
    buffer.write('''    <li class="section-title"><a href="''');
    buffer.write(context0.self.href);
    buffer.write('''#constants">Constants</a></li>''');
    var context22 = context0.self;
    var context23 = context22.publicConstantsSorted;
    for (var context24 in context23) {
      buffer.writeln();
      buffer.write('''      <li>''');
      buffer.write(context24.linkedName);
      buffer.write('''</li>''');
    }
  }
  buffer.writeln();
  var context25 = context0.self;
  if (context25.hasPublicProperties) {
    buffer.writeln();
    buffer.write('''    <li class="section-title"><a href="''');
    buffer.write(context0.self.href);
    buffer.write('''#properties">Properties</a></li>''');
    var context26 = context0.self;
    var context27 = context26.publicPropertiesSorted;
    for (var context28 in context27) {
      buffer.writeln();
      buffer.write('''      <li>''');
      buffer.write(context28.linkedName);
      buffer.write('''</li>''');
    }
  }
  buffer.writeln();
  var context29 = context0.self;
  if (context29.hasPublicFunctions) {
    buffer.writeln();
    buffer.write('''    <li class="section-title"><a href="''');
    buffer.write(context0.self.href);
    buffer.write('''#functions">Functions</a></li>''');
    var context30 = context0.self;
    var context31 = context30.publicFunctionsSorted;
    for (var context32 in context31) {
      buffer.writeln();
      buffer.write('''      <li>''');
      buffer.write(context32.linkedName);
      buffer.write('''</li>''');
    }
  }
  buffer.writeln();
  var context33 = context0.self;
  if (context33.hasPublicTypedefs) {
    buffer.writeln();
    buffer.write('''  <li class="section-title"><a href="''');
    buffer.write(context0.self.href);
    buffer.write('''#typedefs">Typedefs</a></li>''');
    var context34 = context0.self;
    var context35 = context34.publicTypedefsSorted;
    for (var context36 in context35) {
      buffer.writeln();
      buffer.write('''  <li>''');
      buffer.write(context36.linkedName);
      buffer.write('''</li>''');
    }
  }
  buffer.writeln();
  var context37 = context0.self;
  if (context37.hasPublicExceptions) {
    buffer.writeln();
    buffer.write('''  <li class="section-title"><a href="''');
    buffer.write(context0.self.href);
    buffer.write('''#exceptions">Exceptions</a></li>''');
    var context38 = context0.self;
    var context39 = context38.publicExceptionsSorted;
    for (var context40 in context39) {
      buffer.writeln();
      buffer.write('''  <li>''');
      buffer.write(context40.linkedName);
      buffer.write('''</li>''');
    }
  }
  buffer.writeln();
  var context41 = context0.self;
  if (context41.hasPublicExtensions) {
    buffer.writeln();
    buffer.write('''  <li class="section-title"><a href="''');
    buffer.write(context0.self.href);
    buffer.write('''#extensions">Extensions</a></li>''');
    var context42 = context0.self;
    var context43 = context42.publicExtensionsSorted;
    for (var context44 in context43) {
      buffer.writeln();
      buffer.write('''  <li>''');
      buffer.write(context44.linkedName);
      buffer.write('''</li>''');
    }
  }
  buffer.writeln();
  buffer.write('''</ol>
''');

  return buffer.toString();
}

String _renderCategory_partial_typedef_10(Typedef context2) {
  final buffer = StringBuffer();
  if (context2.isCallable) {
    var context3 = context2.asCallable;
    buffer.writeln();
    buffer.write('''  <dt id="''');
    buffer.writeEscaped(context3.htmlId);
    buffer.write('''" class="callable''');
    if (context3.isInherited) {
      buffer.write(''' inherited''');
    }
    buffer.write('''">
    <span class="name''');
    if (context3.isDeprecated) {
      buffer.write(''' deprecated''');
    }
    buffer.write('''">''');
    buffer.write(context3.linkedName);
    buffer.write('''</span>''');
    buffer.write(context3.linkedGenericParameters);
    buffer.write('''<span class="signature">
      <span class="returntype parameter">= ''');
    buffer.write(context3.modelType.linkedName);
    buffer.write('''</span>
    </span>
    ''');
    buffer.write(
      __renderCategory_partial_typedef_10_partial_categorization_0(context3),
    );
    buffer.writeln();
    buffer.write('''  </dt>
  <dd''');
    if (context3.isInherited) {
      buffer.write(''' class="inherited"''');
    }
    buffer.write('''>
    ''');
    buffer.write(context3.oneLineDoc);
    buffer.write('\n    ');
    buffer.write(
      __renderCategory_partial_typedef_10_partial_attributes_1(context3),
    );
    buffer.writeln();
    buffer.write('''  </dd>''');
  }
  if (!context2.isCallable) {
    buffer.write('\n  ');
    buffer.write(__renderCategory_partial_typedef_10_partial_type_2(context2));
  }
  buffer.writeln();

  return buffer.toString();
}

String _renderClass_partial_available_extensions_9(Class context1) =>
    _deduplicated__available_extensions(context1);

String _renderClass_partial_constructors_11(Class context1) =>
    _deduplicated__constructors(context1);

String _renderClass_partial_container_annotations_10(Class context1) =>
    _deduplicated__container_annotations(context1);

String _renderClass_partial_deprecated_library_banner_4(
  ClassTemplateData context0,
) {
  final buffer = StringBuffer();
  var context1 = context0.library;
  if (context1.isDeprecated) {
    buffer.writeln();
    buffer.write('''<div class="markdown-alert markdown-alert-warning">
  <p class="markdown-alert-title">Deprecated</p>
  <p>The <a href="''');
    buffer.write(context1.library.href);
    buffer.write('''">''');
    buffer.writeEscaped(context1.library.displayName);
    buffer.write('''</a> library is deprecated.''');
    var context2 = context1.library;
    if (context2.hasDeprecationMessage) {
      buffer.write(' ');
      buffer.write(context2.library.deprecationMessageHtml);
    }
    buffer.write('''</p>
</div>''');
  }
  buffer.writeln();

  return buffer.toString();
}

String _renderClass_partial_documentation_5(Class context1) =>
    _deduplicated__documentation(context1);

String _renderClass_partial_footer_19(ClassTemplateData context0) =>
    _deduplicated__footer(context0);

String _renderClass_partial_head_0(ClassTemplateData context0) =>
    _deduplicated__head(context0);

String _renderClass_partial_instance_fields_12(Class context1) =>
    _deduplicated__instance_fields(context1);

String _renderClass_partial_instance_methods_13(Class context1) =>
    _deduplicated__instance_methods(context1);

String _renderClass_partial_instance_operators_14(Class context1) =>
    _deduplicated__instance_operators(context1);

String _renderClass_partial_interfaces_7(Class context1) =>
    _deduplicated__interfaces(context1);

String _renderClass_partial_mixed_in_types_8(Class context1) {
  final buffer = StringBuffer();
  if (context1.hasPublicMixedInTypes) {
    buffer.writeln();
    buffer.write('''  <dt>Mixed-in types</dt>
  <dd>
    <ul class="comma-separated ''');
    buffer.writeEscaped(context1.relationshipsClass);
    buffer.write('''">''');
    var context2 = context1.publicMixedInTypes;
    for (var context3 in context2) {
      buffer.writeln();
      buffer.write('''        <li>''');
      buffer.write(context3.linkedName);
      buffer.write('''</li>''');
    }
    buffer.writeln();
    buffer.write('''    </ul>
  </dd>''');
  }

  return buffer.toString();
}

String _renderClass_partial_search_sidebar_18(ClassTemplateData context0) =>
    _deduplicated__search_sidebar(context0);

String _renderClass_partial_source_link_1(Class context1) =>
    _deduplicated__source_link(context1);

String _renderClass_partial_static_constants_17(Class context1) =>
    _deduplicated__static_constants(context1);

String _renderClass_partial_static_methods_16(Class context1) =>
    _deduplicated__static_methods(context1);

String _renderClass_partial_static_properties_15(Class context1) =>
    _deduplicated__static_properties(context1);

String _renderClass_partial_super_chain_6(Class context1) =>
    _deduplicated__super_chain(context1);

String _renderClass_partial_tags_2(Class context1) =>
    _deduplicated__tags(context1);

String _renderConstructor_partial_annotations_4(Constructor context1) =>
    _deduplicated__annotations(context1);

String _renderConstructor_partial_deprecated_library_banner_3(
  ConstructorTemplateData context0,
) {
  final buffer = StringBuffer();
  var context1 = context0.library;
  if (context1.isDeprecated) {
    buffer.writeln();
    buffer.write('''<div class="markdown-alert markdown-alert-warning">
  <p class="markdown-alert-title">Deprecated</p>
  <p>The <a href="''');
    buffer.write(context1.library.href);
    buffer.write('''">''');
    buffer.writeEscaped(context1.library.displayName);
    buffer.write('''</a> library is deprecated.''');
    var context2 = context1.library;
    if (context2.hasDeprecationMessage) {
      buffer.write(' ');
      buffer.write(context2.library.deprecationMessageHtml);
    }
    buffer.write('''</p>
</div>''');
  }
  buffer.writeln();

  return buffer.toString();
}

String _renderConstructor_partial_documentation_5(Constructor context1) =>
    _deduplicated__documentation(context1);

String _renderConstructor_partial_footer_8(ConstructorTemplateData context0) =>
    _deduplicated__footer(context0);

String _renderConstructor_partial_head_0(ConstructorTemplateData context0) =>
    _deduplicated__head(context0);

String _renderConstructor_partial_search_sidebar_7(
  ConstructorTemplateData context0,
) => _deduplicated__search_sidebar(context0);

String _renderConstructor_partial_source_code_6(Constructor context1) =>
    _deduplicated__source_code(context1);

String _renderConstructor_partial_source_link_1(Constructor context1) =>
    _deduplicated__source_link(context1);

String _renderConstructor_partial_tags_2(Constructor context1) =>
    _deduplicated__tags(context1);

String _renderEnum_partial_available_extensions_9(Enum context1) =>
    _deduplicated__available_extensions(context1);

String _renderEnum_partial_container_annotations_10(Enum context1) =>
    _deduplicated__container_annotations(context1);

String _renderEnum_partial_deprecated_library_banner_4(
  EnumTemplateData context0,
) {
  final buffer = StringBuffer();
  var context1 = context0.library;
  if (context1.isDeprecated) {
    buffer.writeln();
    buffer.write('''<div class="markdown-alert markdown-alert-warning">
  <p class="markdown-alert-title">Deprecated</p>
  <p>The <a href="''');
    buffer.write(context1.library.href);
    buffer.write('''">''');
    buffer.writeEscaped(context1.library.displayName);
    buffer.write('''</a> library is deprecated.''');
    var context2 = context1.library;
    if (context2.hasDeprecationMessage) {
      buffer.write(' ');
      buffer.write(context2.library.deprecationMessageHtml);
    }
    buffer.write('''</p>
</div>''');
  }
  buffer.writeln();

  return buffer.toString();
}

String _renderEnum_partial_documentation_5(Enum context1) =>
    _deduplicated__documentation(context1);

String _renderEnum_partial_footer_19(EnumTemplateData context0) =>
    _deduplicated__footer(context0);

String _renderEnum_partial_head_0(EnumTemplateData context0) =>
    _deduplicated__head(context0);

String _renderEnum_partial_instance_fields_12(Enum context1) =>
    _deduplicated__instance_fields(context1);

String _renderEnum_partial_instance_methods_13(Enum context1) =>
    _deduplicated__instance_methods(context1);

String _renderEnum_partial_instance_operators_14(Enum context1) =>
    _deduplicated__instance_operators(context1);

String _renderEnum_partial_interfaces_7(Enum context1) =>
    _deduplicated__interfaces(context1);

String _renderEnum_partial_mixed_in_types_8(Enum context1) {
  final buffer = StringBuffer();
  if (context1.hasPublicMixedInTypes) {
    buffer.writeln();
    buffer.write('''  <dt>Mixed-in types</dt>
  <dd>
    <ul class="comma-separated ''');
    buffer.writeEscaped(context1.relationshipsClass);
    buffer.write('''">''');
    var context2 = context1.publicMixedInTypes;
    for (var context3 in context2) {
      buffer.writeln();
      buffer.write('''        <li>''');
      buffer.write(context3.linkedName);
      buffer.write('''</li>''');
    }
    buffer.writeln();
    buffer.write('''    </ul>
  </dd>''');
  }

  return buffer.toString();
}

String _renderEnum_partial_search_sidebar_18(EnumTemplateData context0) =>
    _deduplicated__search_sidebar(context0);

String _renderEnum_partial_source_link_1(Enum context1) =>
    _deduplicated__source_link(context1);

String _renderEnum_partial_static_constants_17(Enum context1) =>
    _deduplicated__static_constants(context1);

String _renderEnum_partial_static_methods_16(Enum context1) =>
    _deduplicated__static_methods(context1);

String _renderEnum_partial_static_properties_15(Enum context1) =>
    _deduplicated__static_properties(context1);

String _renderEnum_partial_super_chain_6(Enum context1) =>
    _deduplicated__super_chain(context1);

String _renderEnum_partial_tags_2(Enum context1) =>
    _deduplicated__tags(context1);

String _renderError_partial_footer_3(PackageTemplateData context0) =>
    _deduplicated__footer(context0);

String _renderError_partial_head_0(PackageTemplateData context0) =>
    _deduplicated__head(context0);

String _renderError_partial_packages_2(PackageTemplateData context0) =>
    _deduplicated__packages(context0);

String _renderError_partial_search_sidebar_1(PackageTemplateData context0) =>
    _deduplicated__search_sidebar(context0);

String _renderExtensionType_partial_available_extensions_7(
  ExtensionType context1,
) => _deduplicated__available_extensions(context1);

String _renderExtensionType_partial_constructors_9(ExtensionType context1) =>
    _deduplicated__constructors(context1);

String _renderExtensionType_partial_container_annotations_8(
  ExtensionType context1,
) => _deduplicated__container_annotations(context1);

String _renderExtensionType_partial_deprecated_library_banner_4<
  T extends ExtensionType
>(ExtensionTypeTemplateData<T> context0) {
  final buffer = StringBuffer();
  var context1 = context0.library;
  if (context1.isDeprecated) {
    buffer.writeln();
    buffer.write('''<div class="markdown-alert markdown-alert-warning">
  <p class="markdown-alert-title">Deprecated</p>
  <p>The <a href="''');
    buffer.write(context1.library.href);
    buffer.write('''">''');
    buffer.writeEscaped(context1.library.displayName);
    buffer.write('''</a> library is deprecated.''');
    var context2 = context1.library;
    if (context2.hasDeprecationMessage) {
      buffer.write(' ');
      buffer.write(context2.library.deprecationMessageHtml);
    }
    buffer.write('''</p>
</div>''');
  }
  buffer.writeln();

  return buffer.toString();
}

String _renderExtensionType_partial_documentation_5(ExtensionType context1) =>
    _deduplicated__documentation(context1);

String _renderExtensionType_partial_footer_17<T extends ExtensionType>(
  ExtensionTypeTemplateData<T> context0,
) => _deduplicated__footer(context0);

String _renderExtensionType_partial_head_0<T extends ExtensionType>(
  ExtensionTypeTemplateData<T> context0,
) => _deduplicated__head(context0);

String _renderExtensionType_partial_instance_fields_10(
  ExtensionType context1,
) => _deduplicated__instance_fields(context1);

String _renderExtensionType_partial_instance_methods_11(
  ExtensionType context1,
) => _deduplicated__instance_methods(context1);

String _renderExtensionType_partial_instance_operators_12(
  ExtensionType context1,
) => _deduplicated__instance_operators(context1);

String _renderExtensionType_partial_interfaces_6(ExtensionType context1) =>
    _deduplicated__interfaces(context1);

String _renderExtensionType_partial_search_sidebar_16<T extends ExtensionType>(
  ExtensionTypeTemplateData<T> context0,
) => _deduplicated__search_sidebar(context0);

String _renderExtensionType_partial_source_link_1(ExtensionType context1) =>
    _deduplicated__source_link(context1);

String _renderExtensionType_partial_static_constants_15(
  ExtensionType context1,
) => _deduplicated__static_constants(context1);

String _renderExtensionType_partial_static_methods_14(ExtensionType context1) =>
    _deduplicated__static_methods(context1);

String _renderExtensionType_partial_static_properties_13(
  ExtensionType context1,
) => _deduplicated__static_properties(context1);

String _renderExtensionType_partial_tags_2(ExtensionType context1) =>
    _deduplicated__tags(context1);

String _renderExtension_partial_container_annotations_6(Extension context1) =>
    _deduplicated__container_annotations(context1);

String _renderExtension_partial_deprecated_library_banner_4<
  T extends Extension
>(ExtensionTemplateData<T> context0) {
  final buffer = StringBuffer();
  var context1 = context0.library;
  if (context1.isDeprecated) {
    buffer.writeln();
    buffer.write('''<div class="markdown-alert markdown-alert-warning">
  <p class="markdown-alert-title">Deprecated</p>
  <p>The <a href="''');
    buffer.write(context1.library.href);
    buffer.write('''">''');
    buffer.writeEscaped(context1.library.displayName);
    buffer.write('''</a> library is deprecated.''');
    var context2 = context1.library;
    if (context2.hasDeprecationMessage) {
      buffer.write(' ');
      buffer.write(context2.library.deprecationMessageHtml);
    }
    buffer.write('''</p>
</div>''');
  }
  buffer.writeln();

  return buffer.toString();
}

String _renderExtension_partial_documentation_5(Extension context1) =>
    _deduplicated__documentation(context1);

String _renderExtension_partial_footer_14<T extends Extension>(
  ExtensionTemplateData<T> context0,
) => _deduplicated__footer(context0);

String _renderExtension_partial_head_0<T extends Extension>(
  ExtensionTemplateData<T> context0,
) => _deduplicated__head(context0);

String _renderExtension_partial_instance_fields_7(Extension context1) =>
    _deduplicated__instance_fields(context1);

String _renderExtension_partial_instance_methods_8(Extension context1) =>
    _deduplicated__instance_methods(context1);

String _renderExtension_partial_instance_operators_9(Extension context1) =>
    _deduplicated__instance_operators(context1);

String _renderExtension_partial_search_sidebar_13<T extends Extension>(
  ExtensionTemplateData<T> context0,
) => _deduplicated__search_sidebar(context0);

String _renderExtension_partial_source_link_1(Extension context1) =>
    _deduplicated__source_link(context1);

String _renderExtension_partial_static_constants_12(Extension context1) =>
    _deduplicated__static_constants(context1);

String _renderExtension_partial_static_methods_11(Extension context1) =>
    _deduplicated__static_methods(context1);

String _renderExtension_partial_static_properties_10(Extension context1) =>
    _deduplicated__static_properties(context1);

String _renderExtension_partial_tags_2(Extension context1) =>
    _deduplicated__tags(context1);

String _renderFunction_partial_callable_multiline_5(ModelFunction context1) {
  final buffer = StringBuffer();
  buffer.write(
    __renderFunction_partial_callable_multiline_5_partial_annotations_0(
      context1,
    ),
  );
  buffer.writeln();
  buffer.write('''<span class="returntype">''');
  buffer.write(context1.modelType.returnType.linkedName);
  buffer.write('''</span>
''');
  buffer.write(
    __renderFunction_partial_callable_multiline_5_partial_name_summary_1(
      context1,
    ),
  );
  buffer.write(context1.genericParameters);
  buffer.write('''(<wbr>''');
  if (context1.hasParameters) {
    buffer.write(context1.linkedParamsLines);
  }
  buffer.write(''')
''');

  return buffer.toString();
}

String _renderFunction_partial_deprecated_library_banner_4(
  FunctionTemplateData context0,
) {
  final buffer = StringBuffer();
  var context1 = context0.library;
  if (context1.isDeprecated) {
    buffer.writeln();
    buffer.write('''<div class="markdown-alert markdown-alert-warning">
  <p class="markdown-alert-title">Deprecated</p>
  <p>The <a href="''');
    buffer.write(context1.library.href);
    buffer.write('''">''');
    buffer.writeEscaped(context1.library.displayName);
    buffer.write('''</a> library is deprecated.''');
    var context2 = context1.library;
    if (context2.hasDeprecationMessage) {
      buffer.write(' ');
      buffer.write(context2.library.deprecationMessageHtml);
    }
    buffer.write('''</p>
</div>''');
  }
  buffer.writeln();

  return buffer.toString();
}

String _renderFunction_partial_documentation_7(ModelFunction context1) =>
    _deduplicated__documentation(context1);

String _renderFunction_partial_footer_10(FunctionTemplateData context0) =>
    _deduplicated__footer(context0);

String _renderFunction_partial_head_0(FunctionTemplateData context0) =>
    _deduplicated__head(context0);

String _renderFunction_partial_search_sidebar_9(
  FunctionTemplateData context0,
) => _deduplicated__search_sidebar(context0);

String _renderFunction_partial_source_code_8(ModelFunction context1) =>
    _deduplicated__source_code(context1);

String _renderFunction_partial_source_link_1(ModelFunction context1) =>
    _deduplicated__source_link(context1);

String _renderFunction_partial_tags_2(ModelFunction context1) =>
    _deduplicated__tags(context1);

String _renderIndex_partial_documentation_1(Package context1) =>
    _deduplicated__documentation(context1);

String _renderLibrary_partial_documentation_4(Library context1) =>
    _deduplicated__documentation(context1);

String _renderLibrary_partial_extension_type_8(ExtensionType context3) {
  final buffer = StringBuffer();
  buffer.write('''<dt id="''');
  buffer.writeEscaped(context3.htmlId);
  buffer.write('''">
    <span class="name ''');
  if (context3.isDeprecated) {
    buffer.write('''deprecated''');
  }
  buffer.write('''">''');
  buffer.write(context3.linkedName);
  buffer.write('''</span> ''');
  buffer.write(
    __renderCategory_partial_container_3_partial_categorization_0(context3),
  );
  buffer.writeln();
  buffer.write('''</dt>
<dd>
    ''');
  buffer.write(context3.oneLineDoc);
  buffer.writeln();
  buffer.write('''</dd>
''');

  return buffer.toString();
}

String _renderLibrary_partial_footer_17(LibraryTemplateData context0) =>
    _deduplicated__footer(context0);

String _renderLibrary_partial_head_0(LibraryTemplateData context0) =>
    _deduplicated__head(context0);

String _renderLibrary_partial_packages_16(LibraryTemplateData context0) =>
    _deduplicated__packages(context0);

String _renderLibrary_partial_search_sidebar_15(LibraryTemplateData context0) =>
    _deduplicated__search_sidebar(context0);

String _renderLibrary_partial_source_link_1(Library context1) =>
    _deduplicated__source_link(context1);

String _renderLibrary_partial_tags_2(Library context1) =>
    _deduplicated__tags(context1);

String _renderMethod_partial_callable_multiline_4(Method context1) {
  final buffer = StringBuffer();
  buffer.write(
    __renderMethod_partial_callable_multiline_4_partial_annotations_0(context1),
  );
  buffer.writeln();
  buffer.write('''<span class="returntype">''');
  buffer.write(context1.modelType.returnType.linkedName);
  buffer.write('''</span>
''');
  buffer.write(
    __renderMethod_partial_callable_multiline_4_partial_name_summary_1(
      context1,
    ),
  );
  buffer.write(context1.genericParameters);
  buffer.write('''(<wbr>''');
  if (context1.hasParameters) {
    buffer.write(context1.linkedParamsLines);
  }
  buffer.write(''')
''');

  return buffer.toString();
}

String _renderMethod_partial_deprecated_library_banner_3(
  MethodTemplateData context0,
) {
  final buffer = StringBuffer();
  var context1 = context0.library;
  if (context1.isDeprecated) {
    buffer.writeln();
    buffer.write('''<div class="markdown-alert markdown-alert-warning">
  <p class="markdown-alert-title">Deprecated</p>
  <p>The <a href="''');
    buffer.write(context1.library.href);
    buffer.write('''">''');
    buffer.writeEscaped(context1.library.displayName);
    buffer.write('''</a> library is deprecated.''');
    var context2 = context1.library;
    if (context2.hasDeprecationMessage) {
      buffer.write(' ');
      buffer.write(context2.library.deprecationMessageHtml);
    }
    buffer.write('''</p>
</div>''');
  }
  buffer.writeln();

  return buffer.toString();
}

String _renderMethod_partial_documentation_6(Method context1) =>
    _deduplicated__documentation(context1);

String _renderMethod_partial_footer_9(MethodTemplateData context0) =>
    _deduplicated__footer(context0);

String _renderMethod_partial_head_0(MethodTemplateData context0) =>
    _deduplicated__head(context0);

String _renderMethod_partial_search_sidebar_8(MethodTemplateData context0) =>
    _deduplicated__search_sidebar(context0);

String _renderMethod_partial_source_code_7(Method context1) =>
    _deduplicated__source_code(context1);

String _renderMethod_partial_source_link_1(Method context1) =>
    _deduplicated__source_link(context1);

String _renderMethod_partial_tags_2(Method context1) =>
    _deduplicated__tags(context1);

String _renderMixin_partial_annotations_9(Mixin context1) =>
    _deduplicated__annotations(context1);

String _renderMixin_partial_available_extensions_8(Mixin context1) =>
    _deduplicated__available_extensions(context1);

String _renderMixin_partial_deprecated_library_banner_4(
  MixinTemplateData context0,
) {
  final buffer = StringBuffer();
  var context1 = context0.library;
  if (context1.isDeprecated) {
    buffer.writeln();
    buffer.write('''<div class="markdown-alert markdown-alert-warning">
  <p class="markdown-alert-title">Deprecated</p>
  <p>The <a href="''');
    buffer.write(context1.library.href);
    buffer.write('''">''');
    buffer.writeEscaped(context1.library.displayName);
    buffer.write('''</a> library is deprecated.''');
    var context2 = context1.library;
    if (context2.hasDeprecationMessage) {
      buffer.write(' ');
      buffer.write(context2.library.deprecationMessageHtml);
    }
    buffer.write('''</p>
</div>''');
  }
  buffer.writeln();

  return buffer.toString();
}

String _renderMixin_partial_documentation_5(Mixin context1) =>
    _deduplicated__documentation(context1);

String _renderMixin_partial_footer_17(MixinTemplateData context0) =>
    _deduplicated__footer(context0);

String _renderMixin_partial_head_0(MixinTemplateData context0) =>
    _deduplicated__head(context0);

String _renderMixin_partial_instance_fields_10(Mixin context1) =>
    _deduplicated__instance_fields(context1);

String _renderMixin_partial_instance_methods_11(Mixin context1) =>
    _deduplicated__instance_methods(context1);

String _renderMixin_partial_instance_operators_12(Mixin context1) =>
    _deduplicated__instance_operators(context1);

String _renderMixin_partial_interfaces_7(Mixin context1) =>
    _deduplicated__interfaces(context1);

String _renderMixin_partial_search_sidebar_16(MixinTemplateData context0) =>
    _deduplicated__search_sidebar(context0);

String _renderMixin_partial_source_link_1(Mixin context1) =>
    _deduplicated__source_link(context1);

String _renderMixin_partial_static_constants_15(Mixin context1) =>
    _deduplicated__static_constants(context1);

String _renderMixin_partial_static_methods_14(Mixin context1) =>
    _deduplicated__static_methods(context1);

String _renderMixin_partial_static_properties_13(Mixin context1) =>
    _deduplicated__static_properties(context1);

String _renderMixin_partial_super_chain_6(Mixin context1) =>
    _deduplicated__super_chain(context1);

String _renderMixin_partial_tags_2(Mixin context1) =>
    _deduplicated__tags(context1);

String _renderProperty_partial_accessor_getter_9(Field context1) {
  final buffer = StringBuffer();
  var context2 = context1.getter;
  if (context2 != null) {
    buffer.writeln();
    buffer.write('''  <section id="getter">
    <section class="multi-line-signature">
      ''');
    buffer.write(
      __renderProperty_partial_accessor_getter_9_partial_annotations_0(
        context2,
      ),
    );
    buffer.writeln();
    buffer.write('''      <span class="returntype">''');
    buffer.write(context2.modelType.returnType.linkedName);
    buffer.write('''</span>
      get
      ''');
    buffer.write(
      __renderProperty_partial_accessor_getter_9_partial_name_summary_1(
        context2,
      ),
    );
    buffer.write('\n      ');
    buffer.write(
      __renderProperty_partial_accessor_getter_9_partial_attributes_2(context2),
    );
    buffer.writeln();
    buffer.write('''    </section>
    ''');
    buffer.write(
      __renderProperty_partial_accessor_getter_9_partial_documentation_3(
        context2,
      ),
    );
    buffer.write('\n    ');
    buffer.write(
      __renderProperty_partial_accessor_getter_9_partial_source_code_4(
        context2,
      ),
    );
    buffer.writeln();
    buffer.write('''  </section>''');
  }
  buffer.writeln();

  return buffer.toString();
}

String _renderProperty_partial_accessor_setter_10(Field context1) {
  final buffer = StringBuffer();
  var context2 = context1.setter;
  if (context2 != null) {
    buffer.writeln();
    buffer.write('''  <section id="setter">
    <section class="multi-line-signature">
      ''');
    buffer.write(
      __renderProperty_partial_accessor_getter_9_partial_annotations_0(
        context2,
      ),
    );
    buffer.writeln();
    buffer.write('''      set
      <span class="name ''');
    if (context2.isDeprecated) {
      buffer.write('''deprecated''');
    }
    buffer.write('''">''');
    buffer.writeEscaped(context2.definingCombo.name);
    buffer.write('''</span>
      <span class="signature">(<wbr>''');
    buffer.write(context2.linkedParamsNoMetadata);
    buffer.write(''')</span>
      ''');
    buffer.write(
      __renderProperty_partial_accessor_getter_9_partial_attributes_2(context2),
    );
    buffer.writeln();
    buffer.write('''    </section>
    ''');
    buffer.write(
      __renderProperty_partial_accessor_getter_9_partial_documentation_3(
        context2,
      ),
    );
    buffer.write('\n    ');
    buffer.write(
      __renderProperty_partial_accessor_getter_9_partial_source_code_4(
        context2,
      ),
    );
    buffer.writeln();
    buffer.write('''  </section>''');
  }
  buffer.writeln();

  return buffer.toString();
}

String _renderProperty_partial_annotations_4(Field context1) =>
    _deduplicated__annotations(context1);

String _renderProperty_partial_deprecated_library_banner_3(
  PropertyTemplateData context0,
) {
  final buffer = StringBuffer();
  var context1 = context0.library;
  if (context1.isDeprecated) {
    buffer.writeln();
    buffer.write('''<div class="markdown-alert markdown-alert-warning">
  <p class="markdown-alert-title">Deprecated</p>
  <p>The <a href="''');
    buffer.write(context1.library.href);
    buffer.write('''">''');
    buffer.writeEscaped(context1.library.displayName);
    buffer.write('''</a> library is deprecated.''');
    var context2 = context1.library;
    if (context2.hasDeprecationMessage) {
      buffer.write(' ');
      buffer.write(context2.library.deprecationMessageHtml);
    }
    buffer.write('''</p>
</div>''');
  }
  buffer.writeln();

  return buffer.toString();
}

String _renderProperty_partial_documentation_7(Field context1) =>
    _deduplicated__documentation(context1);

String _renderProperty_partial_footer_12(PropertyTemplateData context0) =>
    _deduplicated__footer(context0);

String _renderProperty_partial_head_0(PropertyTemplateData context0) =>
    _deduplicated__head(context0);

String _renderProperty_partial_name_summary_5(Field context1) =>
    _deduplicated__name_summary(context1);

String _renderProperty_partial_search_sidebar_11(
  PropertyTemplateData context0,
) => _deduplicated__search_sidebar(context0);

String _renderProperty_partial_source_code_8(Field context1) =>
    _deduplicated__source_code(context1);

String _renderProperty_partial_source_link_1(Field context1) =>
    _deduplicated__source_link(context1);

String _renderProperty_partial_tags_2(Field context1) =>
    _deduplicated__tags(context1);

String _renderSidebarForContainer_partial_container_sidebar_item_0(
  Field context2,
) {
  final buffer = StringBuffer();
  buffer.writeln();
  buffer.write('''
<li''');
  if (context2.isInherited) {
    buffer.write(''' class="inherited"''');
  }
  buffer.write('''>
  ''');
  buffer.write(context2.linkedName);
  if (context2.isProvidedByExtension) {
    var context3 = context2.enclosingExtension;
    buffer.writeln();
    buffer.write('''      <sup
          class="muted"
          title="Available on ''');
    buffer.writeEscaped(context3.extendedElement.nameWithGenericsPlain);
    buffer.write('''">(ext)</sup>''');
  }
  buffer.writeln();
  buffer.write('''</li>''');

  return buffer.toString();
}

String _renderSidebarForContainer_partial_container_sidebar_item_1(
  Method context2,
) {
  final buffer = StringBuffer();
  buffer.writeln();
  buffer.write('''
<li''');
  if (context2.isInherited) {
    buffer.write(''' class="inherited"''');
  }
  buffer.write('''>
  ''');
  buffer.write(context2.linkedName);
  if (context2.isProvidedByExtension) {
    var context3 = context2.enclosingExtension;
    buffer.writeln();
    buffer.write('''      <sup
          class="muted"
          title="Available on ''');
    buffer.writeEscaped(context3.extendedElement.nameWithGenericsPlain);
    buffer.write('''">(ext)</sup>''');
  }
  buffer.writeln();
  buffer.write('''</li>''');

  return buffer.toString();
}

String _renderTopLevelProperty_partial_accessor_getter_10(
  TopLevelVariable context1,
) {
  final buffer = StringBuffer();
  var context2 = context1.getter;
  if (context2 != null) {
    buffer.writeln();
    buffer.write('''  <section id="getter">
    <section class="multi-line-signature">
      ''');
    buffer.write(
      __renderTopLevelProperty_partial_accessor_getter_10_partial_annotations_0(
        context2,
      ),
    );
    buffer.writeln();
    buffer.write('''      <span class="returntype">''');
    buffer.write(context2.modelType.returnType.linkedName);
    buffer.write('''</span>
      get
      ''');
    buffer.write(
      __renderTopLevelProperty_partial_accessor_getter_10_partial_name_summary_1(
        context2,
      ),
    );
    buffer.write('\n      ');
    buffer.write(
      __renderTopLevelProperty_partial_accessor_getter_10_partial_attributes_2(
        context2,
      ),
    );
    buffer.writeln();
    buffer.write('''    </section>
    ''');
    buffer.write(
      __renderTopLevelProperty_partial_accessor_getter_10_partial_documentation_3(
        context2,
      ),
    );
    buffer.write('\n    ');
    buffer.write(
      __renderTopLevelProperty_partial_accessor_getter_10_partial_source_code_4(
        context2,
      ),
    );
    buffer.writeln();
    buffer.write('''  </section>''');
  }
  buffer.writeln();

  return buffer.toString();
}

String _renderTopLevelProperty_partial_accessor_setter_11(
  TopLevelVariable context1,
) {
  final buffer = StringBuffer();
  var context2 = context1.setter;
  if (context2 != null) {
    buffer.writeln();
    buffer.write('''  <section id="setter">
    <section class="multi-line-signature">
      ''');
    buffer.write(
      __renderTopLevelProperty_partial_accessor_getter_10_partial_annotations_0(
        context2,
      ),
    );
    buffer.writeln();
    buffer.write('''      set
      <span class="name ''');
    if (context2.isDeprecated) {
      buffer.write('''deprecated''');
    }
    buffer.write('''">''');
    buffer.writeEscaped(context2.definingCombo.name);
    buffer.write('''</span>
      <span class="signature">(<wbr>''');
    buffer.write(context2.linkedParamsNoMetadata);
    buffer.write(''')</span>
      ''');
    buffer.write(
      __renderTopLevelProperty_partial_accessor_getter_10_partial_attributes_2(
        context2,
      ),
    );
    buffer.writeln();
    buffer.write('''    </section>
    ''');
    buffer.write(
      __renderTopLevelProperty_partial_accessor_getter_10_partial_documentation_3(
        context2,
      ),
    );
    buffer.write('\n    ');
    buffer.write(
      __renderTopLevelProperty_partial_accessor_getter_10_partial_source_code_4(
        context2,
      ),
    );
    buffer.writeln();
    buffer.write('''  </section>''');
  }
  buffer.writeln();

  return buffer.toString();
}

String _renderTopLevelProperty_partial_annotations_5(
  TopLevelVariable context1,
) => _deduplicated__annotations(context1);

String _renderTopLevelProperty_partial_deprecated_library_banner_4(
  TopLevelVariable context1,
) {
  final buffer = StringBuffer();
  var context2 = context1.library;
  if (context2.isDeprecated) {
    buffer.writeln();
    buffer.write('''<div class="markdown-alert markdown-alert-warning">
  <p class="markdown-alert-title">Deprecated</p>
  <p>The <a href="''');
    buffer.write(context2.library.href);
    buffer.write('''">''');
    buffer.writeEscaped(context2.library.displayName);
    buffer.write('''</a> library is deprecated.''');
    var context3 = context2.library;
    if (context3.hasDeprecationMessage) {
      buffer.write(' ');
      buffer.write(context3.library.deprecationMessageHtml);
    }
    buffer.write('''</p>
</div>''');
  }
  buffer.writeln();

  return buffer.toString();
}

String _renderTopLevelProperty_partial_documentation_8(
  TopLevelVariable context1,
) => _deduplicated__documentation(context1);

String _renderTopLevelProperty_partial_footer_13(
  TopLevelPropertyTemplateData context0,
) => _deduplicated__footer(context0);

String _renderTopLevelProperty_partial_head_0(
  TopLevelPropertyTemplateData context0,
) => _deduplicated__head(context0);

String _renderTopLevelProperty_partial_name_summary_6(
  TopLevelVariable context1,
) => _deduplicated__name_summary(context1);

String _renderTopLevelProperty_partial_search_sidebar_12(
  TopLevelPropertyTemplateData context0,
) => _deduplicated__search_sidebar(context0);

String _renderTopLevelProperty_partial_source_code_9(
  TopLevelVariable context1,
) => _deduplicated__source_code(context1);

String _renderTopLevelProperty_partial_source_link_1(
  TopLevelVariable context1,
) => _deduplicated__source_link(context1);

String _renderTopLevelProperty_partial_tags_2(TopLevelVariable context1) =>
    _deduplicated__tags(context1);

String _renderTypedef_partial_deprecated_library_banner_4(
  TypedefTemplateData context0,
) {
  final buffer = StringBuffer();
  var context1 = context0.library;
  if (context1.isDeprecated) {
    buffer.writeln();
    buffer.write('''<div class="markdown-alert markdown-alert-warning">
  <p class="markdown-alert-title">Deprecated</p>
  <p>The <a href="''');
    buffer.write(context1.library.href);
    buffer.write('''">''');
    buffer.writeEscaped(context1.library.displayName);
    buffer.write('''</a> library is deprecated.''');
    var context2 = context1.library;
    if (context2.hasDeprecationMessage) {
      buffer.write(' ');
      buffer.write(context2.library.deprecationMessageHtml);
    }
    buffer.write('''</p>
</div>''');
  }
  buffer.writeln();

  return buffer.toString();
}

String _renderTypedef_partial_documentation_6(Typedef context1) =>
    _deduplicated__documentation(context1);

String _renderTypedef_partial_footer_9(TypedefTemplateData context0) =>
    _deduplicated__footer(context0);

String _renderTypedef_partial_head_0(TypedefTemplateData context0) =>
    _deduplicated__head(context0);

String _renderTypedef_partial_search_sidebar_8(TypedefTemplateData context0) =>
    _deduplicated__search_sidebar(context0);

String _renderTypedef_partial_source_code_7(Typedef context1) =>
    _deduplicated__source_code(context1);

String _renderTypedef_partial_source_link_1(Typedef context1) =>
    _deduplicated__source_link(context1);

String _renderTypedef_partial_tags_2(Typedef context1) =>
    _deduplicated__tags(context1);

String _renderTypedef_partial_typedef_multiline_5(Typedef context1) {
  final buffer = StringBuffer();
  if (context1.isCallable) {
    var context2 = context1.asCallable;
    if (context2.hasAnnotations) {
      buffer.writeln();
      buffer.write('''    <div>
      <ol class="annotation-list">''');
      var context3 = context2.annotations;
      for (var context4 in context3) {
        buffer.writeln();
        buffer.write('''      <li>''');
        buffer.write(context4.linkedNameWithParameters);
        buffer.write('''</li>''');
      }
      buffer.writeln();
      buffer.write('''    </ol>
    </div>''');
    }
    if (context2.isConst) {
      buffer.write('''const ''');
    }
    buffer.write('''<span class="name ''');
    if (context2.isDeprecated) {
      buffer.write('''deprecated''');
    }
    buffer.write('''">''');
    buffer.writeEscaped(context2.name);
    buffer.write('''</span>''');
    buffer.write(context2.linkedGenericParameters);
    buffer.write(''' =
     <span class="returntype">''');
    buffer.write(context2.modelType.linkedName);
    buffer.write('''</span>''');
  }
  if (!context1.isCallable) {
    buffer.write('\n  ');
    buffer.write(
      __renderTypedef_partial_typedef_multiline_5_partial_type_multiline_0(
        context1,
      ),
    );
  }
  buffer.writeln();

  return buffer.toString();
}

String __renderCategory_partial_callable_8_partial_attributes_1(
  ModelFunctionTyped context2,
) => _deduplicated__attributes(context2);

String __renderCategory_partial_callable_8_partial_categorization_0(
  ModelFunctionTyped context2,
) => _deduplicated__categorization(context2);

String __renderCategory_partial_constant_6_partial_attributes_1(
  TopLevelVariable context2,
) => _deduplicated__attributes(context2);

String __renderCategory_partial_constant_6_partial_categorization_0(
  TopLevelVariable context2,
) => _deduplicated__categorization(context2);

String __renderCategory_partial_container_3_partial_categorization_0(
  Container context2,
) => _deduplicated__categorization(context2);

String __renderCategory_partial_library_2_partial_categorization_0(
  Library context2,
) => _deduplicated__categorization(context2);

String __renderCategory_partial_typedef_10_partial_attributes_1(
  FunctionTypedef context3,
) => _deduplicated__attributes(context3);

String __renderCategory_partial_typedef_10_partial_categorization_0(
  FunctionTypedef context3,
) => _deduplicated__categorization(context3);

String __renderCategory_partial_typedef_10_partial_type_2(Typedef context2) {
  final buffer = StringBuffer();
  buffer.write('''<dt id="''');
  buffer.writeEscaped(context2.htmlId);
  buffer.write('''" class="''');
  if (context2.isInherited) {
    buffer.write(''' inherited''');
  }
  buffer.write('''">
  <span class="name''');
  if (context2.isDeprecated) {
    buffer.write(''' deprecated''');
  }
  buffer.write('''">''');
  buffer.write(context2.linkedName);
  buffer.write('''</span>''');
  buffer.write(context2.linkedGenericParameters);
  buffer.writeln();
  buffer.write('''    = ''');
  buffer.write(context2.modelType.linkedName);
  buffer.writeln();
  buffer.write('''  </span>
  ''');
  buffer.write(
    ___renderCategory_partial_typedef_10_partial_type_2_partial_categorization_0(
      context2,
    ),
  );
  buffer.writeln();
  buffer.write('''</dt>
<dd''');
  if (context2.isInherited) {
    buffer.write(''' class="inherited"''');
  }
  buffer.write('''>
  ''');
  buffer.write(context2.oneLineDoc);
  buffer.write('\n  ');
  buffer.write(
    ___renderCategory_partial_typedef_10_partial_type_2_partial_attributes_1(
      context2,
    ),
  );
  buffer.writeln();
  buffer.write('''</dd>
''');

  return buffer.toString();
}

String __renderClass_partial_instance_fields_12_partial_property_0(
  Field context2,
) {
  final buffer = StringBuffer();
  buffer.write('''<dt id="''');
  buffer.writeEscaped(context2.htmlId);
  buffer.write('''" class="property''');
  if (context2.isInherited) {
    buffer.write(''' inherited''');
  }
  buffer.write('''">
  <span class="name">''');
  buffer.write(context2.linkedName);
  buffer.write('''</span>
  <span class="signature">''');
  buffer.write(context2.arrow);
  buffer.write(' ');
  buffer.write(context2.modelType.linkedName);
  buffer.write('''</span>
  ''');
  buffer.write(
    ___renderClass_partial_instance_fields_12_partial_property_0_partial_categorization_0(
      context2,
    ),
  );
  buffer.writeln();
  buffer.write('''</dt>
<dd''');
  if (context2.isInherited) {
    buffer.write(''' class="inherited"''');
  }
  buffer.write('''>''');
  if (context2.isProvidedByExtension) {
    var context3 = context2.enclosingExtension;
    buffer.writeln();
    buffer.write('''      <p class="from-extension">
        <span>Available on ''');
    buffer.write(context3.extendedElement.linkedName);
    buffer.write(''',
        provided by the ''');
    buffer.write(context3.linkedName);
    buffer.write(''' extension</span>
      </p>''');
  }
  buffer.write('\n  ');
  buffer.write(context2.oneLineDoc);
  buffer.write('\n  ');
  buffer.write(
    ___renderClass_partial_instance_fields_12_partial_property_0_partial_attributes_1(
      context2,
    ),
  );
  buffer.writeln();
  buffer.write('''</dd>
''');

  return buffer.toString();
}

String __renderClass_partial_instance_methods_13_partial_callable_0(
  Method context2,
) {
  final buffer = StringBuffer();
  buffer.write('''<dt id="''');
  buffer.writeEscaped(context2.htmlId);
  buffer.write('''" class="callable''');
  if (context2.isInherited) {
    buffer.write(''' inherited''');
  }
  buffer.write('''">
  <span class="name''');
  if (context2.isDeprecated) {
    buffer.write(''' deprecated''');
  }
  buffer.write('''">''');
  buffer.write(context2.linkedName);
  buffer.write('''</span>''');
  buffer.write(context2.linkedGenericParameters);
  buffer.write('''<span class="signature">(<wbr>''');
  buffer.write(context2.linkedParamsNoMetadata);
  buffer.write(''')
    <span class="returntype parameter">&#8594; ''');
  buffer.write(context2.modelType.returnType.linkedName);
  buffer.write('''</span>
  </span>
  ''');
  buffer.write(
    ___renderClass_partial_instance_methods_13_partial_callable_0_partial_categorization_0(
      context2,
    ),
  );
  buffer.writeln();
  buffer.write('''</dt>
<dd''');
  if (context2.isInherited) {
    buffer.write(''' class="inherited"''');
  }
  buffer.write('''>''');
  if (context2.isProvidedByExtension) {
    var context3 = context2.enclosingExtension;
    buffer.writeln();
    buffer.write('''      <p class="from-extension">
        <span>Available on ''');
    buffer.write(context3.extendedElement.linkedName);
    buffer.write(''',
        provided by the ''');
    buffer.write(context3.linkedName);
    buffer.write(''' extension</span>
      </p>''');
  }
  buffer.write('\n  ');
  buffer.write(context2.oneLineDoc);
  buffer.write('\n  ');
  buffer.write(
    ___renderClass_partial_instance_methods_13_partial_callable_0_partial_attributes_1(
      context2,
    ),
  );
  buffer.writeln();
  buffer.write('''</dd>
''');

  return buffer.toString();
}

String __renderClass_partial_static_constants_17_partial_constant_0(
  Field context2,
) {
  final buffer = StringBuffer();
  buffer.write('''<dt id="''');
  buffer.writeEscaped(context2.htmlId);
  buffer.write('''" class="constant">''');
  if (context2.isEnumValue) {
    buffer.writeln();
    buffer.write('''    <span class="name ''');
    if (context2.isDeprecated) {
      buffer.write('''deprecated''');
    }
    buffer.write('''">''');
    buffer.write(context2.name);
    buffer.write('''</span>''');
  }
  if (!context2.isEnumValue) {
    buffer.writeln();
    buffer.write('''    <span class="name ''');
    if (context2.isDeprecated) {
      buffer.write('''deprecated''');
    }
    buffer.write('''">''');
    buffer.write(context2.linkedName);
    buffer.write('''</span>''');
  }
  buffer.writeln();
  buffer.write('''  <span class="signature">&#8594; const ''');
  buffer.write(context2.modelType.linkedName);
  buffer.write('''</span>
  ''');
  buffer.write(
    ___renderClass_partial_instance_fields_12_partial_property_0_partial_categorization_0(
      context2,
    ),
  );
  buffer.writeln();
  buffer.write('''</dt>
<dd>
  ''');
  buffer.write(context2.oneLineDoc);
  buffer.write('\n  ');
  buffer.write(
    ___renderClass_partial_instance_fields_12_partial_property_0_partial_attributes_1(
      context2,
    ),
  );
  if (context2.hasConstantValueForDisplay) {
    buffer.writeln();
    buffer.write('''    <div>
      <span class="signature"><code>''');
    buffer.write(context2.constantValueTruncated);
    buffer.write('''</code></span>
    </div>''');
  }
  buffer.writeln();
  buffer.write('''</dd>
''');

  return buffer.toString();
}

String __renderFunction_partial_callable_multiline_5_partial_annotations_0(
  ModelFunction context1,
) => _deduplicated__annotations(context1);

String __renderFunction_partial_callable_multiline_5_partial_name_summary_1(
  ModelFunction context1,
) => _deduplicated__name_summary(context1);

String __renderMethod_partial_callable_multiline_4_partial_annotations_0(
  Method context1,
) => _deduplicated__annotations(context1);

String __renderMethod_partial_callable_multiline_4_partial_name_summary_1(
  Method context1,
) => _deduplicated__name_summary(context1);

String __renderProperty_partial_accessor_getter_9_partial_annotations_0(
  ContainerAccessor context2,
) => _deduplicated__annotations(context2);

String __renderProperty_partial_accessor_getter_9_partial_attributes_2(
  ContainerAccessor context2,
) => _deduplicated__attributes(context2);

String __renderProperty_partial_accessor_getter_9_partial_documentation_3(
  ContainerAccessor context2,
) => _deduplicated__documentation(context2);

String __renderProperty_partial_accessor_getter_9_partial_name_summary_1(
  ContainerAccessor context2,
) => _deduplicated__name_summary(context2);

String __renderProperty_partial_accessor_getter_9_partial_source_code_4(
  ContainerAccessor context2,
) => _deduplicated__source_code(context2);

String
__renderTopLevelProperty_partial_accessor_getter_10_partial_annotations_0(
  Accessor context2,
) => _deduplicated__annotations(context2);

String __renderTopLevelProperty_partial_accessor_getter_10_partial_attributes_2(
  Accessor context2,
) => _deduplicated__attributes(context2);

String
__renderTopLevelProperty_partial_accessor_getter_10_partial_documentation_3(
  Accessor context2,
) => _deduplicated__documentation(context2);

String
__renderTopLevelProperty_partial_accessor_getter_10_partial_name_summary_1(
  Accessor context2,
) => _deduplicated__name_summary(context2);

String
__renderTopLevelProperty_partial_accessor_getter_10_partial_source_code_4(
  Accessor context2,
) => _deduplicated__source_code(context2);

String __renderTypedef_partial_typedef_multiline_5_partial_type_multiline_0(
  Typedef context1,
) {
  final buffer = StringBuffer();
  if (context1.hasAnnotations) {
    buffer.writeln();
    buffer.write('''<div>
  <ol class="annotation-list">''');
    var context2 = context1.annotations;
    for (var context3 in context2) {
      buffer.writeln();
      buffer.write('''    <li>''');
      buffer.write(context3.linkedNameWithParameters);
      buffer.write('''</li>''');
    }
    buffer.writeln();
    buffer.write('''  </ol>
</div>''');
  }
  buffer.writeln();
  buffer.write(
    ___renderTypedef_partial_typedef_multiline_5_partial_type_multiline_0_partial_name_summary_0(
      context1,
    ),
  );
  buffer.write(context1.genericParameters);
  buffer.write(''' = ''');
  buffer.write(context1.modelType.linkedName);
  buffer.write('''</span>
''');

  return buffer.toString();
}

String ___renderCategory_partial_typedef_10_partial_type_2_partial_attributes_1(
  Typedef context2,
) => _deduplicated__attributes(context2);

String
___renderCategory_partial_typedef_10_partial_type_2_partial_categorization_0(
  Typedef context2,
) => _deduplicated__categorization(context2);

String
___renderClass_partial_instance_fields_12_partial_property_0_partial_attributes_1(
  Field context2,
) => _deduplicated__attributes(context2);

String
___renderClass_partial_instance_fields_12_partial_property_0_partial_categorization_0(
  Field context2,
) => _deduplicated__categorization(context2);

String
___renderClass_partial_instance_methods_13_partial_callable_0_partial_attributes_1(
  Method context2,
) => _deduplicated__attributes(context2);

String
___renderClass_partial_instance_methods_13_partial_callable_0_partial_categorization_0(
  Method context2,
) => _deduplicated__categorization(context2);

String
___renderTypedef_partial_typedef_multiline_5_partial_type_multiline_0_partial_name_summary_0(
  Typedef context1,
) => _deduplicated__name_summary(context1);

extension on StringBuffer {
  void writeEscaped(String? value) {
    write(htmlEscape.convert(value ?? ''));
  }
}

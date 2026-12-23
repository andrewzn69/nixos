# derived grays pick up a tint, writing every key keeps them neutral

{
  system = "tinted8";

  dark = {
    palette = {
      black = "#161616";
      red = "#FB4B4B";
      green = "#23D55C";
      yellow = "#F9CC25";
      blue = "#4A92FB";
      magenta = "#AC76FB";
      cyan = "#26D5E6";
      white = "#F2F4F8";

      black-bright = "#6F6F6F";
      red-bright = "#FC8787";
      green-bright = "#4DE87F";
      yellow-bright = "#FBDA61";
      blue-bright = "#86B6FC";
      magenta-bright = "#D0B1FD";
      cyan-bright = "#5DE0EC";
      white-bright = "#FFFFFF";

      black-dim = "#111111";
      red-dim = "#B03535";
      green-dim = "#199540";
      yellow-dim = "#AE8F1A";
      blue-dim = "#3466B0";
      magenta-dim = "#7853B0";
      cyan-dim = "#1B95A1";
      white-dim = "#C6C6C6";

      gray = "#8D8D8D";
      gray-bright = "#A8A8A8";
      gray-dim = "#6F6F6F";
      orange = "#FC811F";
      orange-bright = "#FDA35B";
      orange-dim = "#B05A16";

      # stays gray because apps use brown as a shade of accent
      brown = "#C6C6C6";
      brown-bright = "#D4D4D4";
      brown-dim = "#A8A8A8";
    };

    syntax = {
      "comment" = "#808080";
      "comment.block" = "#808080";
      "comment.documentation" = "#808080";
      "comment.line" = "#808080";

      "constant" = "#FC811F";
      "constant.character" = "#26D5E6";
      "constant.character.entity" = "#26D5E6";
      "constant.character.escape" = "#26D5E6";
      "constant.language" = "#FC811F";
      "constant.numeric" = "#FC811F";
      "constant.numeric.float" = "#FC811F";
      "constant.numeric.hex" = "#FC811F";
      "constant.numeric.integer" = "#FC811F";
      "constant.other" = "#FC811F";

      "entity" = "#F2F4F8";
      "entity.name" = "#F2F4F8";
      "entity.name.class" = "#F9CC25";
      "entity.name.function" = "#4A92FB";
      "entity.name.function.constructor" = "#F9CC25";
      "entity.name.label" = "#F2F4F8";
      "entity.name.namespace" = "#F9CC25";
      "entity.name.section" = "#4A92FB";
      "entity.name.tag" = "#FB4B4B";
      "entity.name.type" = "#F9CC25";
      "entity.name.type.class" = "#F9CC25";
      "entity.name.type.enum" = "#F9CC25";
      "entity.name.type.struct" = "#F9CC25";
      "entity.other" = "#F2F4F8";
      "entity.other.attribute-name" = "#FC811F";
      "entity.other.inherited-class" = "#F9CC25";

      "invalid" = "#FB4B4B";
      "invalid.deprecated" = "#F9CC25";
      "invalid.illegal" = "#FB4B4B";

      "keyword" = "#AC76FB";
      "keyword.control" = "#AC76FB";
      "keyword.control.flow" = "#AC76FB";
      "keyword.control.import" = "#AC76FB";
      "keyword.declaration" = "#AC76FB";
      "keyword.operator" = "#26D5E6";
      "keyword.other" = "#AC76FB";

      "markup" = "#F2F4F8";
      "markup.bold" = "#F2F4F8";
      "markup.changed" = "#F9CC25";
      "markup.deleted" = "#FB4B4B";
      "markup.heading" = "#4A92FB";
      "markup.inserted" = "#23D55C";
      "markup.italic" = "#F2F4F8";
      "markup.link" = "#F2F4F8";
      "markup.list" = "#26D5E6";
      "markup.list.numbered" = "#26D5E6";
      "markup.list.unnumbered" = "#26D5E6";
      "markup.quote" = "#808080";
      "markup.raw" = "#23D55C";
      "markup.underline" = "#F2F4F8";

      "meta" = "#F2F4F8";
      "meta.annotation" = "#F9CC25";
      "meta.block" = "#F2F4F8";
      "meta.class" = "#F2F4F8";
      "meta.embedded" = "#F2F4F8";
      "meta.function" = "#F2F4F8";
      "meta.import" = "#F2F4F8";
      "meta.object" = "#F2F4F8";
      "meta.preprocessor" = "#AC76FB";
      "meta.tag" = "#F2F4F8";
      "meta.type" = "#F2F4F8";

      "punctuation" = "#C6C6C6";
      "punctuation.definition" = "#C6C6C6";
      "punctuation.definition.comment" = "#808080";
      "punctuation.definition.string" = "#23D55C";
      "punctuation.brackets" = "#C6C6C6";
      "punctuation.brackets.angle" = "#C6C6C6";
      "punctuation.brackets.curly" = "#C6C6C6";
      "punctuation.brackets.round" = "#C6C6C6";
      "punctuation.brackets.square" = "#C6C6C6";
      "punctuation.section" = "#C6C6C6";
      "punctuation.separator" = "#C6C6C6";

      "source" = "#F2F4F8";
      "text" = "#F2F4F8";

      "storage" = "#AC76FB";
      "storage.modifier" = "#AC76FB";
      "storage.type" = "#AC76FB";

      "string" = "#23D55C";
      "string.interpolated" = "#26D5E6";
      "string.other" = "#23D55C";
      "string.quoted" = "#23D55C";
      "string.quoted.double" = "#23D55C";
      "string.quoted.single" = "#23D55C";
      "string.regexp" = "#26D5E6";
      "string.template" = "#23D55C";
      "string.unquoted" = "#23D55C";

      "support" = "#4A92FB";
      "support.class" = "#F9CC25";
      "support.constant" = "#FC811F";
      "support.function" = "#4A92FB";
      "support.function.builtin" = "#4A92FB";
      "support.other" = "#4A92FB";
      "support.type" = "#F9CC25";
      "support.variable" = "#FB4B4B";

      "variable" = "#F2F4F8";
      "variable.language" = "#FB4B4B";
      "variable.other" = "#F2F4F8";
      "variable.other.constant" = "#FC811F";
      "variable.other.object" = "#F2F4F8";
      "variable.other.object.property" = "#FB4B4B";
      "variable.parameter" = "#F2F4F8";
    };

    ui = {
      accent.normal = "#F2F4F8";
      border.normal = "#393939";

      global.normal.background = "#161616";
      global.normal.foreground = "#F2F4F8";
      global.dark.background = "#111111";
      global.dark.foreground = "#A8A8A8";
      global.light.background = "#1C1C1C";
      global.light.foreground = "#F2F4F8";
      chrome.normal.background = "#1F1F1F";
      chrome.normal.foreground = "#F2F4F8";
      chrome.dark.background = "#111111";
      chrome.dark.foreground = "#8D8D8D";
      chrome.light.background = "#262626";
      chrome.light.foreground = "#F2F4F8";
      tooltip.background = "#1C1C1C";
      tooltip.foreground = "#F2F4F8";

      cursor.normal.background = "#F2F4F8";
      cursor.normal.foreground = "#161616";
      cursor.muted.background = "#6F6F6F";
      cursor.muted.foreground = "#161616";

      gutter.background = "#161616";
      gutter.foreground = "#808080";
      indent-guide.background = "#262626";
      indent-guide.active.background = "#3D3D3D";
      whitespace.foreground = "#3D3D3D";

      highlight.line.background = "#1F1F1F";
      highlight.line.foreground = "#F2F4F8";
      highlight.search.background = "#3A3A3A";
      highlight.search.foreground = "#F2F4F8";
      highlight.text.background = "#2E2E2E";
      highlight.text.foreground = "#F2F4F8";
      highlight.text.active.background = "#3A3A3A";
      highlight.text.active.foreground = "#F2F4F8";
      highlight.button.background = "#F2F4F8";
      highlight.button.foreground = "#161616";

      selection.background = "#393939";
      selection.foreground = "#F2F4F8";
      selection.inactive.background = "#2E2E2E";

      link.normal.background = "#161616";
      link.normal.foreground = "#F2F4F8";

      status.error = "#FB4B4B";
      status.warning = "#F9CC25";
      status.success = "#23D55C";
      status.info = "#4A92FB";

      deprecated = "#6F6F6F";
    };
  };
}

# writes every key to keep colors off derived values and builder defaults

{
  system = "tinted8";

  dark = {
    palette = {
      black = "#171A1C";
      red = "#CC241D";
      green = "#98971A";
      yellow = "#D79921";
      blue = "#458588";
      magenta = "#B16286";
      cyan = "#689D6A";
      white = "#EBDBB2";

      black-bright = "#4D4C44";
      red-bright = "#FB4934";
      green-bright = "#B8BB26";
      yellow-bright = "#FABD2F";
      blue-bright = "#83A598";
      magenta-bright = "#D3869B";
      cyan-bright = "#8EC07C";
      white-bright = "#FBF1C7";

      black-dim = "#131516";
      red-dim = "#9B1611";
      green-dim = "#65650F";
      yellow-dim = "#A77514";
      blue-dim = "#2F5F61";
      magenta-dim = "#914467";
      cyan-dim = "#4D7B4F";
      white-dim = "#D2C4A1";

      gray = "#8C8570";
      gray-bright = "#A49B81";
      gray-dim = "#767161";
      orange = "#FE8019";
      orange-bright = "#FEA256";
      orange-dim = "#DA6200";
      brown = "#B36656";
      brown-bright = "#C47767";
      brown-dim = "#8F4B3D";
    };

    syntax = {
      "comment" = "#8C8570";
      "comment.block" = "#8C8570";
      "comment.documentation" = "#8C8570";
      "comment.line" = "#8C8570";

      "constant" = "#D3869B";
      "constant.character" = "#FE8019";
      "constant.character.entity" = "#FE8019";
      "constant.character.escape" = "#FE8019";
      "constant.language" = "#D3869B";
      "constant.numeric" = "#D3869B";
      "constant.numeric.float" = "#D3869B";
      "constant.numeric.hex" = "#D3869B";
      "constant.numeric.integer" = "#D3869B";
      "constant.other" = "#D3869B";

      "entity" = "#EBDBB2";
      "entity.name" = "#EBDBB2";
      "entity.name.class" = "#D79921";
      "entity.name.function" = "#98971A";
      "entity.name.function.constructor" = "#D79921";
      "entity.name.label" = "#EBDBB2";
      "entity.name.namespace" = "#D79921";
      "entity.name.section" = "#FB4934";
      "entity.name.tag" = "#FB4934";
      "entity.name.type" = "#D79921";
      "entity.name.type.class" = "#D79921";
      "entity.name.type.enum" = "#D79921";
      "entity.name.type.struct" = "#D79921";
      "entity.other" = "#EBDBB2";
      "entity.other.attribute-name" = "#83A598";
      "entity.other.inherited-class" = "#D79921";

      "invalid" = "#FB4934";
      "invalid.deprecated" = "#D79921";
      "invalid.illegal" = "#FB4934";

      "keyword" = "#FB4934";
      "keyword.control" = "#FB4934";
      "keyword.control.flow" = "#FB4934";
      "keyword.control.import" = "#8EC07C";
      "keyword.declaration" = "#FB4934";
      "keyword.operator" = "#FE8019";
      "keyword.other" = "#FB4934";

      "markup" = "#EBDBB2";
      "markup.bold" = "#EBDBB2";
      "markup.changed" = "#D79921";
      "markup.deleted" = "#FB4934";
      "markup.heading" = "#FB4934";
      "markup.inserted" = "#98971A";
      "markup.italic" = "#EBDBB2";
      "markup.link" = "#B36656";
      "markup.list" = "#FE8019";
      "markup.list.numbered" = "#FE8019";
      "markup.list.unnumbered" = "#FE8019";
      "markup.quote" = "#8C8570";
      "markup.raw" = "#8EC07C";
      "markup.underline" = "#EBDBB2";

      "meta" = "#EBDBB2";
      "meta.annotation" = "#8EC07C";
      "meta.block" = "#EBDBB2";
      "meta.class" = "#EBDBB2";
      "meta.embedded" = "#EBDBB2";
      "meta.function" = "#EBDBB2";
      "meta.import" = "#EBDBB2";
      "meta.object" = "#EBDBB2";
      "meta.preprocessor" = "#8EC07C";
      "meta.tag" = "#EBDBB2";
      "meta.type" = "#EBDBB2";

      "punctuation" = "#FE8019";
      "punctuation.definition" = "#FE8019";
      "punctuation.definition.comment" = "#8C8570";
      "punctuation.definition.string" = "#98971A";
      "punctuation.brackets" = "#FE8019";
      "punctuation.brackets.angle" = "#FE8019";
      "punctuation.brackets.curly" = "#FE8019";
      "punctuation.brackets.round" = "#FE8019";
      "punctuation.brackets.square" = "#FE8019";
      "punctuation.section" = "#FE8019";
      "punctuation.separator" = "#FE8019";

      "source" = "#EBDBB2";
      "text" = "#EBDBB2";

      "storage" = "#FB4934";
      "storage.modifier" = "#FB4934";
      "storage.type" = "#FB4934";

      "string" = "#98971A";
      "string.interpolated" = "#FE8019";
      "string.other" = "#98971A";
      "string.quoted" = "#98971A";
      "string.quoted.double" = "#98971A";
      "string.quoted.single" = "#98971A";
      "string.regexp" = "#98971A";
      "string.template" = "#98971A";
      "string.unquoted" = "#98971A";

      "support" = "#FE8019";
      "support.class" = "#FE8019";
      "support.constant" = "#D3869B";
      "support.function" = "#98971A";
      "support.function.builtin" = "#FE8019";
      "support.other" = "#FE8019";
      "support.type" = "#FE8019";
      "support.variable" = "#FE8019";

      "variable" = "#EBDBB2";
      "variable.language" = "#FE8019";
      "variable.other" = "#EBDBB2";
      "variable.other.constant" = "#D3869B";
      "variable.other.object" = "#EBDBB2";
      "variable.other.object.property" = "#83A598";
      "variable.parameter" = "#83A598";
    };

    ui = {
      accent.normal = "#B36656";
      border.normal = "#2F3131";

      global.normal.background = "#171A1C";
      global.normal.foreground = "#EBDBB2";
      global.dark.background = "#131516";
      global.dark.foreground = "#A49B81";
      global.light.background = "#232628";
      global.light.foreground = "#EBDBB2";
      chrome.normal.background = "#232628";
      chrome.normal.foreground = "#EBDBB2";
      chrome.dark.background = "#131516";
      chrome.dark.foreground = "#A49B81";
      chrome.light.background = "#282C2D";
      chrome.light.foreground = "#EBDBB2";
      tooltip.background = "#232628";
      tooltip.foreground = "#EBDBB2";

      cursor.normal.background = "#B36656";
      cursor.normal.foreground = "#171A1C";
      cursor.muted.background = "#767161";
      cursor.muted.foreground = "#171A1C";

      gutter.background = "#171A1C";
      gutter.foreground = "#767161";
      indent-guide.background = "#232628";
      indent-guide.active.background = "#4D4C44";
      whitespace.foreground = "#4D4C44";

      highlight.line.background = "#282C2D";
      highlight.line.foreground = "#B36656";
      highlight.search.background = "#3D2D2B";
      highlight.search.foreground = "#EBDBB2";
      highlight.text.background = "#2F3131";
      highlight.text.foreground = "#EBDBB2";
      highlight.text.active.background = "#3D2D2B";
      highlight.text.active.foreground = "#EBDBB2";
      highlight.button.background = "#B36656";
      highlight.button.foreground = "#171A1C";

      selection.background = "#2F3131";
      selection.foreground = "#EBDBB2";
      selection.inactive.background = "#282C2D";

      link.normal.background = "#171A1C";
      link.normal.foreground = "#B36656";

      status.error = "#FB4934";
      status.warning = "#D79921";
      status.success = "#98971A";
      status.info = "#83A598";

      deprecated = "#767161";
    };
  };
}

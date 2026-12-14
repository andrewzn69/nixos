# converts base16 theme to tinted8 palette, syntax and ui colors

{ lib, ... }:

let
  neutrals = {
    black = "base00";
    black-bright = "base03";
    white = "base05";
    white-bright = "base07";
  };

  mirrored = {
    black = "white";
    black-bright = "white-dim";
    white = "black";
    white-bright = "black-dim";
  };

  hues = {
    red = "base08";
    orange = "base09";
    yellow = "base0A";
    green = "base0B";
    cyan = "base0C";
    blue = "base0D";
    magenta = "base0E";
    brown = "base0F";
  };

  terminalHues = [
    "red"
    "yellow"
    "green"
    "cyan"
    "blue"
    "magenta"
  ];

  uiRoles = {
    chrome.normal.background = "base01";
    chrome.normal.foreground = "base04";
    selection.background = "base02";
    global.light.foreground = "base06";
    whitespace.foreground = "base03";
  };

  syntaxRoles = {
    "comment" = "base03";
    "punctuation.definition.comment" = "base03";
    "text" = "base05";
    "source" = "base05";
    "punctuation.separator" = "base05";
    "keyword.operator" = "base05";
    "variable" = "base08";
    "entity.name.tag" = "base08";
    "markup.link" = "base08";
    "markup.list" = "base08";
    "markup.deleted" = "base08";
    "constant" = "base09";
    "entity.other.attribute-name" = "base09";
    "entity.name.class" = "base0A";
    "markup.bold" = "base0A";
    "string" = "base0B";
    "entity.other.inherited-class" = "base0B";
    "markup.raw" = "base0B";
    "markup.inserted" = "base0B";
    "support" = "base0C";
    "string.regexp" = "base0C";
    "constant.character.escape" = "base0C";
    "markup.quote" = "base0C";
    "entity.name.function" = "base0D";
    "markup.heading" = "base0D";
    "keyword" = "base0E";
    "storage" = "base0E";
    "markup.italic" = "base0E";
    "markup.changed" = "base0E";
    "invalid.deprecated" = "base0F";
  };
in
{
  required = lib.unique (
    lib.attrValues neutrals
    ++ lib.attrValues hues
    ++ lib.collect lib.isString uiRoles
    ++ lib.attrValues syntaxRoles
  );

  optional = [ ];

  toTinted8 =
    variant: colors:
    let
      neutralName = name: if variant == "dark" then name else mirrored.${name};
      neutralColors = lib.mapAttrs' (
        name: key: lib.nameValuePair (neutralName name) colors.${key}
      ) neutrals;
      hueColors = lib.mapAttrs (_: key: colors.${key}) hues;
      brightHueColors = lib.genAttrs' terminalHues (
        name: lib.nameValuePair "${name}-bright" hueColors.${name}
      );
    in
    {
      palette = neutralColors // hueColors // brightHueColors;
      syntax = lib.mapAttrs (_: key: colors.${key}) syntaxRoles;
      ui = lib.mapAttrsRecursive (_: key: colors.${key}) uiRoles;
    };
}

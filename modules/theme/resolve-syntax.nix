# resolves each tinted8 syntax role to a theme's own color, its closest parent's color or a default from tinted8 builder spec 0.2.0

{ lib }:

let
  darkOrLight =
    dark: light: variant:
    if variant == "dark" then dark else light;

  # keys are whole dotted roles, a role can be a color and a parent of other roles at once
  defaults = {
    "comment" = darkOrLight "gray-dim" "gray-bright";
    "comment.block" = darkOrLight "gray-dim" "gray-bright";
    "comment.documentation" = darkOrLight "gray-dim" "gray-bright";
    "comment.line" = darkOrLight "gray-dim" "gray-bright";
    "constant" = darkOrLight "orange-normal" "orange-normal";
    "constant.character" = darkOrLight "orange-normal" "orange-normal";
    "constant.character.entity" = darkOrLight "orange-normal" "orange-normal";
    "constant.character.escape" = darkOrLight "orange-normal" "orange-normal";
    "constant.language" = darkOrLight "orange-normal" "orange-normal";
    "constant.numeric" = darkOrLight "orange-normal" "orange-normal";
    "constant.numeric.float" = darkOrLight "orange-normal" "orange-normal";
    "constant.numeric.hex" = darkOrLight "orange-normal" "orange-normal";
    "constant.numeric.integer" = darkOrLight "orange-normal" "orange-normal";
    "constant.other" = darkOrLight "orange-normal" "orange-normal";
    "entity" = darkOrLight "white-normal" "black-normal";
    "entity.name" = darkOrLight "white-normal" "black-normal";
    "entity.name.class" = darkOrLight "yellow-normal" "yellow-normal";
    "entity.name.function" = darkOrLight "blue-normal" "blue-normal";
    "entity.name.function.constructor" = darkOrLight "blue-normal" "blue-normal";
    "entity.name.label" = darkOrLight "white-normal" "black-normal";
    "entity.name.namespace" = darkOrLight "yellow-normal" "yellow-normal";
    "entity.name.section" = darkOrLight "cyan-normal" "cyan-normal";
    "entity.name.tag" = darkOrLight "white-normal" "black-normal";
    "entity.name.type" = darkOrLight "cyan-normal" "cyan-normal";
    "entity.name.type.class" = darkOrLight "cyan-normal" "cyan-normal";
    "entity.name.type.enum" = darkOrLight "cyan-normal" "cyan-normal";
    "entity.name.type.struct" = darkOrLight "cyan-normal" "cyan-normal";
    "entity.other" = darkOrLight "white-normal" "black-normal";
    "entity.other.attribute-name" = darkOrLight "magenta-normal" "magenta-normal";
    "entity.other.inherited-class" = darkOrLight "white-normal" "black-normal";
    "invalid" = darkOrLight "red-bright" "red-bright";
    "invalid.deprecated" = darkOrLight "yellow-bright" "yellow-bright";
    "invalid.illegal" = darkOrLight "red-bright" "red-bright";
    "keyword" = darkOrLight "magenta-normal" "magenta-normal";
    "keyword.control" = darkOrLight "magenta-normal" "magenta-normal";
    "keyword.control.flow" = darkOrLight "magenta-normal" "magenta-normal";
    "keyword.control.import" = darkOrLight "magenta-normal" "magenta-normal";
    "keyword.declaration" = darkOrLight "magenta-normal" "magenta-normal";
    "keyword.operator" = darkOrLight "magenta-normal" "magenta-normal";
    "keyword.other" = darkOrLight "magenta-normal" "magenta-normal";
    "markup" = darkOrLight "orange-normal" "orange-normal";
    "markup.bold" = darkOrLight "orange-normal" "orange-normal";
    "markup.changed" = darkOrLight "yellow-bright" "yellow-bright";
    "markup.deleted" = darkOrLight "red-bright" "red-bright";
    "markup.heading" = darkOrLight "magenta-normal" "magenta-normal";
    "markup.inserted" = darkOrLight "green-bright" "green-bright";
    "markup.italic" = darkOrLight "orange-normal" "orange-normal";
    "markup.link" = darkOrLight "yellow-normal" "yellow-normal";
    "markup.list" = darkOrLight "orange-normal" "orange-normal";
    "markup.list.numbered" = darkOrLight "cyan-normal" "cyan-normal";
    "markup.list.unnumbered" = darkOrLight "cyan-normal" "cyan-normal";
    "markup.quote" = darkOrLight "orange-normal" "orange-normal";
    "markup.raw" = darkOrLight "orange-normal" "orange-normal";
    "markup.underline" = darkOrLight "orange-normal" "orange-normal";
    "meta" = darkOrLight "white-normal" "black-normal";
    "meta.annotation" = darkOrLight "orange-normal" "orange-normal";
    "meta.block" = darkOrLight "white-normal" "black-normal";
    "meta.class" = darkOrLight "white-normal" "black-normal";
    "meta.embedded" = darkOrLight "white-normal" "black-normal";
    "meta.function" = darkOrLight "white-normal" "black-normal";
    "meta.import" = darkOrLight "white-normal" "black-normal";
    "meta.object" = darkOrLight "orange-normal" "orange-normal";
    "meta.preprocessor" = darkOrLight "white-normal" "black-normal";
    "meta.tag" = darkOrLight "white-normal" "black-normal";
    "meta.type" = darkOrLight "white-normal" "black-normal";
    "punctuation" = darkOrLight "white-dim" "black-bright";
    "punctuation.definition" = darkOrLight "white-normal" "black-normal";
    "punctuation.definition.comment" = darkOrLight "gray-dim" "gray-bright";
    "punctuation.definition.string" = darkOrLight "green-normal" "green-normal";
    "punctuation.brackets" = darkOrLight "white-dim" "black-bright";
    "punctuation.brackets.angle" = darkOrLight "white-dim" "black-bright";
    "punctuation.brackets.curly" = darkOrLight "white-dim" "black-bright";
    "punctuation.brackets.round" = darkOrLight "white-dim" "black-bright";
    "punctuation.brackets.square" = darkOrLight "white-dim" "black-bright";
    "punctuation.section" = darkOrLight "orange-normal" "orange-normal";
    "punctuation.separator" = darkOrLight "white-normal" "black-normal";
    "source" = darkOrLight "white-normal" "black-normal";
    "storage" = darkOrLight "magenta-normal" "magenta-normal";
    "storage.modifier" = darkOrLight "magenta-normal" "magenta-normal";
    "storage.type" = darkOrLight "magenta-normal" "magenta-normal";
    "string" = darkOrLight "green-normal" "green-normal";
    "string.interpolated" = darkOrLight "green-normal" "green-normal";
    "string.other" = darkOrLight "green-normal" "green-normal";
    "string.quoted" = darkOrLight "green-normal" "green-normal";
    "string.quoted.double" = darkOrLight "green-normal" "green-normal";
    "string.quoted.single" = darkOrLight "green-normal" "green-normal";
    "string.regexp" = darkOrLight "red-normal" "red-normal";
    "string.template" = darkOrLight "green-normal" "green-normal";
    "string.unquoted" = darkOrLight "green-normal" "green-normal";
    "support" = darkOrLight "blue-normal" "blue-normal";
    "support.class" = darkOrLight "blue-normal" "blue-normal";
    "support.constant" = darkOrLight "magenta-normal" "magenta-normal";
    "support.function" = darkOrLight "blue-normal" "blue-normal";
    "support.function.builtin" = darkOrLight "blue-bright" "blue-bright";
    "support.other" = darkOrLight "blue-normal" "blue-normal";
    "support.type" = darkOrLight "blue-normal" "blue-normal";
    "support.variable" = darkOrLight "cyan-normal" "cyan-normal";
    "text" = darkOrLight "white-normal" "black-normal";
    "variable" = darkOrLight "white-normal" "black-normal";
    "variable.language" = darkOrLight "magenta-normal" "magenta-normal";
    "variable.other" = darkOrLight "white-normal" "black-normal";
    "variable.other.constant" = darkOrLight "white-normal" "black-normal";
    "variable.other.object" = darkOrLight "white-normal" "black-normal";
    "variable.other.object.property" = darkOrLight "white-normal" "black-normal";
    "variable.parameter" = darkOrLight "cyan-bright" "cyan-bright";
  };

  # role itself first, then each parent up to its top level
  selfAndParents =
    role:
    let
      segments = lib.splitString "." role;
    in
    map (length: lib.concatStringsSep "." (lib.take length segments)) (
      lib.reverseList (lib.range 1 (lib.length segments))
    );

  # own color goes under default, next to any child roles
  nest =
    flat:
    lib.foldl' lib.recursiveUpdate { } (
      lib.mapAttrsToList (
        role: value: lib.setAttrByPath (lib.splitString "." role ++ [ "default" ]) value
      ) flat
    );
in
{
  inherit nest;

  roles = builtins.attrNames defaults;

  resolve =
    variant: palette: authored:
    nest (
      lib.mapAttrs (
        role: fallback:
        let
          closest = lib.findFirst (key: authored ? ${key}) null (selfAndParents role);
          color = lib.splitString "-" (fallback variant);
        in
        lib.toLower (
          if closest != null then authored.${closest} else palette.${lib.head color}.${lib.last color}
        )
      ) defaults
    );
}

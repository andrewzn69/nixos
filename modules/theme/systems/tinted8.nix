# keys that a tinted8 theme can write

{
  lib,
  palette,
  syntax,
  ui,
  ...
}:

let
  paletteKeys = lib.concatMap (name: [
    name
    "${name}-bright"
    "${name}-dim"
  ]) palette.names;
in
{
  required = map (name: "palette.${name}") palette.required;

  optional =
    map (key: "palette.${key}") (lib.subtractLists palette.required paletteKeys)
    ++ map (role: "syntax.${role}") syntax.roles
    ++ map (role: "ui.${role}") ui.roles;

  toTinted8 = _variant: lib.id;
}

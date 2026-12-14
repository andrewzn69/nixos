# keys that a tinted8 theme can write

{
  lib,
  palette,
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
    ++ map (role: "ui.${role}") ui.roles;

  toTinted8 = lib.id;
}

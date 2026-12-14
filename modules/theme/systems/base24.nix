# converts a base24 theme to tinted8 palette, syntax and ui colors

{ lib, ... }@arguments:

let
  base16 = import ./base16.nix arguments;

  unusedBackgrounds = [
    "base10"
    "base11"
  ];

  # real bright colors replace base16's copies of normal ones
  brightHues = {
    red-bright = "base12";
    yellow-bright = "base13";
    green-bright = "base14";
    cyan-bright = "base15";
    blue-bright = "base16";
    magenta-bright = "base17";
  };
in
{
  required = base16.required ++ unusedBackgrounds ++ lib.attrValues brightHues;

  optional = [ ];

  toTinted8 =
    variant: colors:
    let
      converted = base16.toTinted8 variant colors;
    in
    converted
    // {
      palette = converted.palette // lib.mapAttrs (_: key: colors.${key}) brightHues;
    };
}

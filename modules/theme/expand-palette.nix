# computes optional tinted8 palette colors that a theme doesn't write

{ lib, hsl }:

let
  required = [
    "black"
    "red"
    "green"
    "yellow"
    "blue"
    "magenta"
    "cyan"
    "white"
  ];

  names = required ++ [
    "gray"
    "orange"
    "brown"
  ];

  # numbers from Color Formulas section of tinted8 builder spec
  lightnessStep = 0.12;
  brightSaturation =
    lightness:
    if lightness < 0.5 then
      1.08
    else if lightness < 0.8 then
      1.0
    else
      0.9;
  dimSaturation =
    lightness:
    if lightness < 0.4 then
      1.04
    else if lightness < 0.7 then
      1.07
    else
      1.1;
  orangeHueShift = -10;
  brownHueShift = -15;
  brownSaturation = 0.65;
  brownDarkening = 0.3;

  clamp = number: lib.min 1.0 (lib.max 0.0 number);

  adjust = hex: change: hsl.toHex (change (hsl.fromHex hex));

  # numbers below come from tinted8 builder spec
  bright =
    hex:
    adjust hex (
      color:
      color
      // {
        saturation = clamp (color.saturation * brightSaturation color.lightness);
        lightness = clamp (color.lightness + lightnessStep);
      }
    );

  dim =
    hex:
    adjust hex (
      color:
      color
      // {
        saturation = clamp (color.saturation * dimSaturation color.lightness);
        lightness = clamp (color.lightness - lightnessStep);
      }
    );

  orange = yellow: adjust yellow (color: color // { hue = color.hue + orangeHueShift; });

  brown =
    yellow:
    adjust yellow (color: {
      hue = color.hue + brownHueShift;
      saturation = clamp (color.saturation * brownSaturation);
      lightness = clamp (color.lightness - brownDarkening);
    });

  gray =
    black: white:
    let
      dark = hsl.fromHex black;
      light = hsl.fromHex white;
      gap = dark.hue - light.hue;

      # go around color wheel short way
      shortGap =
        if gap >= 180 then
          gap - 360
        else if gap < -180 then
          gap + 360
        else
          gap;
    in
    hsl.toHex {
      hue = light.hue + shortGap / 2;
      saturation = (dark.saturation + light.saturation) / 2;
      lightness = (dark.lightness + light.lightness) / 2;
    };
in
{
  inherit required names;

  # theme writes red and red-bright, apps read red.normal and red.bright
  expand =
    authored:
    let
      lowercase = lib.mapAttrs (_: lib.toLower) authored;
      normal = name: lowercase.${name} or computed.${name};
      computed = {
        gray = gray (normal "black") (normal "white");
        orange = orange (normal "yellow");
        brown = brown (normal "yellow");
      };
    in
    lib.genAttrs names (name: {
      normal = normal name;
      bright = lowercase."${name}-bright" or (bright (normal name));
      dim = lowercase."${name}-dim" or (dim (normal name));
    });
}

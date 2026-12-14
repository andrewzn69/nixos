# converts between hex and hsl so expand-palette.nix can make colors lighter or darker

{ lib }:

let
  abs = number: if number < 0 then -number else number;
  round = number: builtins.floor (number + 0.5);

  # float division, integer division rounds negatives toward zero before floor runs
  remainder = number: divisor: number - divisor * builtins.floor (number / (divisor * 1.0));

  readChannel = hex: start: lib.fromHexString (builtins.substring start 2 hex) / 255.0;

  writeChannel =
    fraction: lib.toLower (lib.fixedWidthString 2 "0" (lib.toHexString (round (fraction * 255))));
in
{
  fromHex =
    hex:
    let
      red = readChannel hex 1;
      green = readChannel hex 3;
      blue = readChannel hex 5;
      brightest = lib.max red (lib.max green blue);
      darkest = lib.min red (lib.min green blue);
      spread = brightest - darkest;
      lightness = (brightest + darkest) / 2;
    in
    {
      inherit lightness;

      # gray has no hue and no saturation
      saturation = if spread == 0 then 0.0 else spread / (2 * lib.min lightness (1 - lightness));

      # brightest channel picks a third of color wheel, other two pick a spot in it
      hue =
        if spread == 0 then
          0.0
        else if brightest == red then
          60 * remainder ((green - blue) / spread) 6
        else if brightest == green then
          60 * ((blue - red) / spread + 2)
        else
          60 * ((red - green) / spread + 4);
    };

  toHex =
    {
      hue,
      saturation,
      lightness,
    }:
    let
      spread = 2 * saturation * lib.min lightness (1 - lightness);
      darkest = lightness - spread / 2;

      # full strength up to 60 degrees from its own hue, none past 120
      channel =
        ownHue:
        let
          distance = abs (remainder (hue - ownHue + 180) 360 - 180);
          strength = lib.min 1 (lib.max 0 ((120 - distance) / 60.0));
        in
        writeChannel (darkest + spread * strength);
    in
    "#" + channel 0 + channel 120 + channel 240;
}

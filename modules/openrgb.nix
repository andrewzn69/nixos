{ pkgs, ... }:
let
  openrgb = pkgs.symlinkJoin {
    name = "openrgb-without-udev-rules-${pkgs.openrgb.version}";
    paths = [ pkgs.openrgb ];
    postBuild = "rm $out/lib/udev/rules.d/60-openrgb.rules";
    inherit (pkgs.openrgb) meta;
  };
in
{
  services.hardware.openrgb = {
    enable = true;
    package = openrgb;
  };
}

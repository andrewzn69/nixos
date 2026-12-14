{
  config,
  lib,
  pkgs,
  spicetify-nix,
  ...
}:

let
  cfg = config.programs.spicetify;
in
{
  imports = [ spicetify-nix.homeManagerModules.spicetify ];

  programs.spicetify = {
    enable = lib.meta.availableOn pkgs.stdenv.hostPlatform cfg.spotifyPackage;
    wayland = true;
  };
}

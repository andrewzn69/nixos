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
  imports = [
    spicetify-nix.homeManagerModules.spicetify
    ./config/extensions.nix
    ./config/theme.nix
  ];

  programs.spicetify = {
    enable = lib.meta.availableOn pkgs.stdenv.hostPlatform cfg.spotifyPackage;
    wayland = true;
    alwaysEnableDevTools = true;
  };
}

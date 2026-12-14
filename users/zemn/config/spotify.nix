{
  config,
  lib,
  pkgs,
  spicetify-nix,
  ...
}:

let
  cfg = config.programs.spicetify;
  spicePkgs = spicetify-nix.legacyPackages.${pkgs.stdenv.hostPlatform.system};
in
{
  imports = [ spicetify-nix.homeManagerModules.spicetify ];

  programs.spicetify = {
    enable = lib.meta.availableOn pkgs.stdenv.hostPlatform cfg.spotifyPackage;
    wayland = true;
    enabledExtensions = with spicePkgs.extensions; [
      fullAlbumDate
      adblock
      volumePercentage
      beautifulLyrics
      aiBandBlocker
    ];
  };
}

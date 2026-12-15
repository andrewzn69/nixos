{ pkgs, spicetify-nix, ... }:

let
  spicePkgs = spicetify-nix.legacyPackages.${pkgs.stdenv.hostPlatform.system};
in
{
  programs.spicetify.enabledExtensions = with spicePkgs.extensions; [
    fullAlbumDate
    adblock
    volumePercentage
    beautifulLyrics
    aiBandBlocker
  ];
}

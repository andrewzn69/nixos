{
  config,
  lib,
  osConfig,
  pkgs,
  spicetify-nix,
  ...
}:

let
  cfg = config.programs.spicetify;
  spicePkgs = spicetify-nix.legacyPackages.${pkgs.stdenv.hostPlatform.system};
  ui = osConfig.theme.colors.ui;
  hex = role: lib.removePrefix "#" role.default;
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
    theme = spicePkgs.themes.sleek;
    customColorScheme = {
      text = hex ui.global.normal.foreground;
      subtext = hex ui.global.dark.foreground;
      nav-active-text = hex ui.accent.normal;
      main = hex ui.global.normal.background;
      sidebar = hex ui.chrome.normal.background;
      player = hex ui.chrome.normal.background;
      card = hex ui.global.light.background;
      shadow = hex ui.global.dark.background;
      main-secondary = hex ui.global.dark.background;
      button = hex ui.accent.normal;
      button-secondary = hex ui.global.normal.foreground;
      button-active = hex ui.highlight.button.background;
      button-disabled = hex ui.global.light.background;
      nav-active = hex ui.highlight.text.active.background;
      play-button = hex ui.accent.normal;
      tab-active = hex ui.selection.background;
      notification = hex ui.tooltip.background;
      notification-error = hex ui.status.error;
      playback-bar = hex ui.accent.normal;
      misc = hex ui.global.light.foreground;
    };
  };
}

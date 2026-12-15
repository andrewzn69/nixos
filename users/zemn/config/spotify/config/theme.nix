{
  lib,
  osConfig,
  ...
}:

let
  inherit (osConfig.theme.colors) palette ui;
  hex = lib.removePrefix "#";
in
{
  programs.spicetify = {
    theme = {
      name = "crimson";
      src = ./crimson;
      # theme ships css only
      injectThemeJs = false;
    };
    customColorScheme = {
      # read by spotify's own css once spicetify swaps its colors
      text = hex ui.global.normal.foreground.default;
      subtext = hex ui.global.dark.foreground.default;
      main = hex ui.global.normal.background.default;
      main-elevated = hex ui.global.light.background.default;
      highlight = hex ui.global.light.background.default;
      highlight-elevated = hex ui.chrome.light.background.default;
      sidebar = hex ui.global.dark.background.default;
      player = hex ui.global.normal.background.default;
      card = hex ui.global.light.background.default;
      shadow = hex ui.global.dark.background.default;
      button = hex ui.accent.normal.default;
      button-active = hex ui.accent.normal.default;
      button-disabled = hex palette.gray.dim;
      tab-active = hex ui.selection.background.default;
      notification = hex ui.tooltip.background.default;
      notification-error = hex ui.status.error.default;
      misc = hex palette.gray.normal;

      # read by user.css
      frame = hex ui.global.dark.background.default;
      base = hex ui.global.normal.background.default;
      surface0 = hex ui.global.light.background.default;
      surface1 = hex ui.chrome.light.background.default;
      surface2 = hex ui.border.normal.default;
      overlay0 = hex palette.black.bright;
      accent = hex ui.accent.normal.default;
      error = hex ui.status.error.default;
      warning = hex ui.status.warning.default;
      success = hex ui.status.success.default;
      info = hex ui.status.info.default;
    };
  };
}

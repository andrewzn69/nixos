# resolves each tinted8 ui role to a theme's own color or a default from tinted8 builder spec 0.2.0

{ lib }:

let
  darkOrLight =
    dark: light: variant:
    if variant == "dark" then dark else light;

  defaults = {
    accent.normal = darkOrLight "cyan-normal" "cyan-normal";
    border.normal = darkOrLight "gray-dim" "gray-bright";
    chrome.dark.background = darkOrLight "black-dim" "gray-bright";
    chrome.dark.foreground = darkOrLight "white-dim" "black-dim";
    chrome.light.background = darkOrLight "gray-dim" "white-normal";
    chrome.light.foreground = darkOrLight "white-bright" "black-bright";
    chrome.normal.background = darkOrLight "black-bright" "white-dim";
    chrome.normal.foreground = darkOrLight "white-normal" "black-normal";
    cursor.muted.background = darkOrLight "gray-bright" "gray-dim";
    cursor.muted.foreground = darkOrLight "gray-dim" "gray-bright";
    cursor.normal.background = darkOrLight "white-normal" "black-normal";
    cursor.normal.foreground = darkOrLight "black-normal" "white-normal";
    deprecated = darkOrLight "brown-normal" "brown-normal";
    global.dark.background = darkOrLight "black-dim" "white-bright";
    global.dark.foreground = darkOrLight "white-dim" "black-bright";
    global.light.background = darkOrLight "black-bright" "white-dim";
    global.light.foreground = darkOrLight "white-bright" "black-dim";
    global.normal.background = darkOrLight "black-normal" "white-normal";
    global.normal.foreground = darkOrLight "white-normal" "black-normal";
    gutter.background = darkOrLight "black-normal" "white-normal";
    gutter.foreground = darkOrLight "white-dim" "black-bright";
    highlight.button.background = darkOrLight "black-bright" "white-dim";
    highlight.button.foreground = darkOrLight "white-normal" "black-normal";
    highlight.line.background = darkOrLight "gray-dim" "gray-bright";
    highlight.line.foreground = darkOrLight "white-dim" "black-bright";
    highlight.search.background = darkOrLight "black-bright" "white-dim";
    highlight.search.foreground = darkOrLight "yellow-normal" "yellow-normal";
    highlight.text.active.background = darkOrLight "gray-normal" "gray-normal";
    highlight.text.active.foreground = darkOrLight "white-normal" "black-normal";
    highlight.text.background = darkOrLight "gray-dim" "gray-bright";
    highlight.text.foreground = darkOrLight "white-normal" "black-normal";
    indent-guide.active.background = darkOrLight "gray-dim" "gray-bright";
    indent-guide.background = darkOrLight "black-bright" "white-dim";
    link.normal.foreground = darkOrLight "cyan-normal" "cyan-normal";
    link.normal.background = darkOrLight "black-normal" "white-normal";
    selection.background = darkOrLight "black-bright" "white-dim";
    selection.foreground = darkOrLight "white-normal" "black-normal";
    selection.inactive.background = darkOrLight "black-bright" "white-dim";
    status.error = darkOrLight "red-normal" "red-normal";
    status.info = darkOrLight "orange-normal" "orange-normal";
    status.success = darkOrLight "green-normal" "green-normal";
    status.warning = darkOrLight "yellow-normal" "yellow-normal";
    tooltip.background = darkOrLight "black-dim" "white-bright";
    tooltip.foreground = darkOrLight "white-normal" "black-normal";
    whitespace.foreground = darkOrLight "gray-normal" "gray-normal";
  };
in
{
  inherit defaults;

  roles = lib.collect lib.isString (
    lib.mapAttrsRecursive (path: _: lib.concatStringsSep "." path) defaults
  );

  # color sits under default so a role can later get child roles without breaking apps
  resolve =
    variant: palette: authored:
    lib.mapAttrsRecursive (
      path: fallback:
      let
        color = lib.splitString "-" (fallback variant);
      in
      {

        default = lib.toLower (
          authored.${lib.concatStringsSep "." path} or palette.${lib.head color}.${lib.last color}
        );
      }
    ) defaults;
}

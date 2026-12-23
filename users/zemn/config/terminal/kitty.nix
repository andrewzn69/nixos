{
  lib,
  config,
  osConfig,
  ...
}:

let
  inherit (osConfig.theme.colors) palette ui;
in

lib.mkIf (config.terminal == "kitty") {
  programs.kitty = {
    enable = true;

    settings = {
      term = "xterm-kitty";
      editor = "nvim";
      shell_integration = "enabled no-cursor";
      kitty_mod = "ctrl+shift";

      # window
      enable_audio_bell = false;
      remember_window_size = false;
      initial_window_width = 1000;
      initial_window_height = 700;
      placement_strategy = "center";
      hide_window_decorations = false;
      window_padding_width = "5 5";
      enabled_layouts = "*";
      sync_to_monitor = true;

      # cursor and mouse
      cursor_shape = "underline";
      cursor_blink_interval = "0.0";
      cursor_stop_blinking_after = "5.0";
      url_style = "single";
      url_prefixes = "http https file ftp irc mailto news git";
      detect_urls = true;

      # fonts
      font_family = "JetBrainsMono Nerd Font";
      bold_font = "auto";
      # TODO: replace with cartographcf italic
      italic_font = "auto";
      font_size = "11.0";

      foreground = ui.global.normal.foreground.default;
      background = ui.global.normal.background.default; # kitty renders this lighter for some reason
      selection_foreground = ui.selection.foreground.default;
      selection_background = ui.selection.background.default;

      cursor = palette.white.dim;
      cursor_text_color = ui.cursor.normal.foreground.default;

      url_color = ui.link.normal.foreground.default;

      active_border_color = ui.accent.normal.default;
      inactive_border_color = ui.border.normal.default;
      bell_border_color = ui.status.warning.default;

      wayland_titlebar_color = "background";

      # 16 terminal colors
      color0 = palette.black.normal;
      color1 = palette.red.normal;
      color2 = palette.green.normal;
      color3 = palette.yellow.normal;
      color4 = palette.blue.normal;
      color5 = palette.magenta.normal;
      color6 = palette.cyan.normal;
      color7 = palette.gray.bright;
      color8 = palette.black.bright;
      color9 = palette.red.bright;
      color10 = palette.green.bright;
      color11 = palette.yellow.bright;
      color12 = palette.blue.bright;
      color13 = palette.magenta.bright;
      color14 = palette.cyan.bright;
      color15 = palette.white.bright;
    };

    keybindings = {
      # clear terminal
      "ctrl+space" = "combine : clear_terminal scrollback active : send_text normal,application \\x0c";
      # delete a word
      "ctrl+backspace" = "send_text all \\x17";
    };
  };
}

{ osConfig, zorya, ... }:

let
  inherit (osConfig.theme.colors) palette ui;
in
{
  imports = [ zorya.homeManagerModules.default ];

  programs.zorya = {
    enable = true;

    settings = {
      version = 1;

      theme = {
        colors = {
          background = ui.global.normal.background.default;
          surface = ui.chrome.light.background.default;
          border = ui.border.normal.default;
          muted = ui.border.normal.default;
          text = ui.global.normal.foreground.default;
          primary = ui.accent.normal.default;
          secondary = palette.green.normal;
          tertiary = palette.blue.normal;
          icon = ui.accent.normal.default;
        };
        fonts = {
          family = "Cantarell";
          size = 14;
        };
        spacing = {
          margin = 10;
          padding = 8;
        };
        border = {
          width = 2;
          radius = 0;
        };
      };

      bar = {
        enabled = true;
        layouts = {
          "*" = {
            left = [ ];
            center = [ "hyprland-workspaces" ];
            right = [ ];
          };
          "HDMI-A-1" = {
            left = [ "hyprland-workspaces" ];
            center = [ "player" ];
            right = [ "clock" ];
          };
          "DP-3" = {
            left = [ "hyprland-workspaces" ];
            center = [
              "cpu"
              "ram"
              "disk"
              "network"
            ];
            right = [ "clock" ];
          };
        };
        spacing = {
          padding = 0;
          paddingLarge = 16;
        };
        border = {
          width = 0;
        };
        colors = {
          background = "transparent";
        };
      };

      widgets = {
        "*" = {
          fonts = {
            iconFamily = "Symbols Nerd Font";
          };
          spacing = {
            gap = 6;
            paddingX = 16;
          };
          border = {
            radius = 0;
          };
        };
        "hyprland-workspaces".spacing = {
          padding = 12;
          paddingX = 12;
          gap = 8;
          buttonSize = 14;
          activeWidth = 36;
        };
        cpu = {
          icon = "";
          interval = "2s";
        };
        ram = {
          icon = "";
          interval = "2s";
          format = "bytes";
          show = "used";
        };
        disk = {
          icon = "󰋊";
          interval = "2s";
          format = "bytes";
          show = "free";
          mount = "/";
        };
        clock = {
          icon = "";
          interval = "1s";
          format = "%H:%M";
        };
        network = {
          icon.upload = "󰜷";
          icon.download = "󰜮";
          interval = "2s";
          unit = "bytes";
          prefix = "binary";
        };
      };

      notifications = {
        enabled = true;
        monitor = "DP-3";
        corner = "top-right";
        width = 240;
        maxChars = 30;
        fonts = {
          family = "IBM Plex Sans";
          size = 13;
          sizeApp = 10;
          sizeSummary = 14;
          sizeBody = 12;
          sizeAction = 12;
          weightApp = 700;
          weightSummary = 600;
          weightBody = 400;
          weightAction = 700;
        };
        colors = {
          background = ui.global.normal.background.default;
          surface = ui.global.light.background.default;
          border = ui.chrome.light.background.default;
          muted = ui.border.normal.default;
          text = ui.global.normal.foreground.default;
          primary = ui.accent.normal.default;
          icon = ui.accent.normal.default;
          app = ui.global.dark.foreground.default;
          summary = ui.global.normal.foreground.default;
          body = palette.white.dim;
          divider = ui.chrome.light.background.default;
          timer = ui.accent.normal.default;
          link = ui.accent.normal.default;
          imageBorder = ui.global.light.background.default;
          action = ui.global.normal.foreground.default;
          actionBackground = "transparent";
          actionBorder = ui.border.normal.default;
          actionHover = "transparent";
          mainAction = ui.highlight.button.foreground.default;
          mainActionBackground = ui.highlight.button.background.default;
          mainActionHover = palette.brown.bright;
          sweep = ui.accent.normal.default;
        };
        spacing = {
          margin = 16;
          padding = 12;
          gap = 8;
        };
        border = {
          width = 2;
          radius = 0;
          divider = 1;
        };
        shadow = {
          x = 0;
          y = 0;
          blur = 0;
        };
        icon = {
          size = 13;
          tile = 0;
          radius = 0;
        };
        image = {
          width = 56;
          height = 40;
          radius = 0;
          border = 1;
        };
        actions = {
          align = "start";
          alignResident = "fill";
          height = 28;
          radius = 0;
          border = 2;
        };
        motion = {
          enter = "wipe";
          enterTime = "300ms";
          update = "sweep";
          updateTime = "700ms";
          updateEase = "cubic-bezier(0.7, 0, 0.3, 1)";
        };
        urgency = {
          low = {
            colors = {
              background = ui.global.normal.background.default;
              border = ui.global.light.background.default;
              muted = ui.global.light.background.default;
              icon = palette.gray.dim;
              app = palette.gray.dim;
              summary = palette.white.dim;
              body = palette.gray.normal;
              timer = ui.accent.normal.default;
            };
            fonts = {
              sizeSummary = 13;
              weightSummary = 500;
            };
          };
          critical = {
            colors = {
              border = ui.accent.normal.default;
              app = palette.brown.dim;
            };
          };
        };
      };
    };
  };
}

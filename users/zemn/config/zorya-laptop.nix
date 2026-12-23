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
          family = "Ubuntu Nerd Font";
          size = 13;
        };
        spacing = {
          margin = 10;
          padding = 10;
        };
        border = {
          width = 1;
          radius = 14;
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
          "eDP-1" = {
            left = [
              "hyprland-workspaces"
              "cpu"
              "ram"
              "disk"
              "network"
            ];
            center = [ ];
            right = [ "clock" ];
          };
        };
        spacing = {
          padding = 0;
        };
        border = {
          width = 0;
        };
        colors = {
          background = ui.global.normal.background.default;
        };
      };

      widgets = {
        "*" = {
          label = "always";
          iconPosition = "start";
          fonts = {
            iconFamily = "Symbols Nerd Font";
          };
          colors = {
            background = "transparent";
          };
          spacing = {
            margin = 0;
            padding = 10;
            paddingX = 10;
            gap = 7;
          };
          border = {
            width = 0;
            radius = 8;
          };
        };
        "hyprland-workspaces" = {
          colors = {
            muted = palette.gray.dim;
          };
          spacing = {
            padding = 10;
            paddingX = 10;
            gap = 6;
            buttonSize = 10;
            activeWidth = 26;
          };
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
          format = "%a %-d %b  %H:%M";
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
        monitor = "eDP-1";
        corner = "top-right";
        maxVisible = 4;
        width = 360;
        maxChars = 45;
        timeouts = {
          plain = "6s";
          image = "8s";
          actions = "10s";
          reply = "15s";
          progress = "5s";
        };
        fonts = {
          family = "Ubuntu Nerd Font";
          size = 13;
          sizeApp = 12;
          sizeSummary = 13;
          sizeBody = 13;
          sizeAction = 12;
          weightApp = 400;
          weightSummary = 700;
          weightBody = 400;
          weightAction = 600;
        };
        colors = {
          background = ui.global.light.background.default;
          surface = ui.chrome.light.background.default;
          border = ui.border.normal.default;
          muted = ui.chrome.light.background.default;
          text = ui.global.normal.foreground.default;
          primary = ui.accent.normal.default;
          icon = ui.accent.normal.default;
          iconTile = ui.border.normal.default;
          app = ui.global.dark.foreground.default;
          summary = ui.global.normal.foreground.default;
          body = palette.white.dim;
          divider = ui.border.normal.default;
          timer = palette.gray.bright;
          link = palette.gray.dim;
          imageBorder = ui.border.normal.default;
          action = ui.global.normal.foreground.default;
          actionBackground = ui.chrome.light.background.default;
          actionBorder = ui.border.normal.default;
          actionHover = ui.border.normal.default;
          mainAction = ui.highlight.button.foreground.default;
          mainActionBackground = ui.highlight.button.background.default;
          mainActionHover = palette.brown.bright;
          sweep = ui.accent.normal.default;
        };
        spacing = {
          margin = 12;
          padding = 12;
          gap = 8;
        };
        border = {
          width = 1;
          radius = 14;
          divider = 0;
        };
        shadow = {
          x = 0;
          y = 2;
          blur = 8;
          color = "rgba(0, 0, 0, 0.55)";
        };
        icon = {
          size = 14;
          tile = 24;
          radius = 7;
        };
        image = {
          width = 76;
          height = 48;
          radius = 8;
          border = 1;
        };
        actions = {
          align = "end";
          alignResident = "fill";
          height = 28;
          radius = 8;
          border = 0;
        };
        motion = {
          enter = "slide";
          enterTime = "550ms";
          enterEase = "cubic-bezier(0.22, 1, 0.36, 1)";
          slideDistance = 28;
          update = "fade";
          updateTime = "700ms";
          updateEase = "ease";
        };
        urgency = {
          low = {
            colors = {
              background = ui.global.normal.background.default;
              border = ui.chrome.light.background.default;
              muted = ui.chrome.normal.background.default;
              icon = palette.gray.normal;
              iconTile = ui.chrome.light.background.default;
              app = palette.gray.dim;
              summary = palette.white.dim;
              body = palette.gray.normal;
              timer = palette.gray.dim;
            };
            fonts = {
              sizeSummary = 13;
              sizeBody = 12;
              weightSummary = 500;
            };
            shadow = {
              x = 0;
              y = 2;
              blur = 8;
              color = "rgba(0, 0, 0, 0.4)";
            };
          };
          critical = {
            colors = {
              border = palette.gray.normal;
              app = ui.global.dark.foreground.default;
            };
          };
        };
      };
    };
  };
}

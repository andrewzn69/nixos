{ zorya, ... }:

{
  imports = [ zorya.homeManagerModules.default ];

  programs.zorya = {
    enable = true;

    settings = {
      version = 1;

      theme = {
        colors = {
          background = "#171A1C";
          surface = "#282C2D";
          border = "#2F3131";
          muted = "#2F3131";
          text = "#EBDBB2";
          primary = "#B36656";
          secondary = "#98971A";
          tertiary = "#458588";
          icon = "#B36656";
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
            center = [ "spotify" ];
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
          background = "#171A1C";
          surface = "#232628";
          border = "#282C2D";
          muted = "#2F3131";
          text = "#EBDBB2";
          primary = "#B36656";
          icon = "#B36656";
          app = "#A49B81";
          summary = "#EBDBB2";
          body = "rgba(235, 219, 178, 0.8)";
          divider = "rgba(235, 219, 178, 0.08)";
          timer = "#B36656";
          link = "#B36656";
          imageBorder = "rgba(235, 219, 178, 0.05)";
          action = "#EBDBB2";
          actionBackground = "transparent";
          actionBorder = "#2F3131";
          actionHover = "transparent";
          mainAction = "#171A1C";
          mainActionBackground = "#B36656";
          mainActionHover = "#C47767";
          sweep = "#B36656";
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
              background = "#171A1C";
              border = "#232628";
              muted = "#232628";
              icon = "#767161";
              app = "#767161";
              summary = "#D2C4A1";
              body = "#8C8570";
              timer = "#4D4C44";
            };
            fonts = {
              sizeSummary = 13;
              weightSummary = 500;
            };
          };
          critical = {
            colors = {
              border = "#B36656";
              app = "rgba(179, 102, 86, 0.8)";
            };
          };
        };
      };
    };
  };
}

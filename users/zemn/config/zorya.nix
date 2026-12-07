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
        duration = 5000;
        width = 240;
        imageSize = 64;
        maxChars = 30;
        fonts = {
          sizeApp = 10;
          sizeSummary = 14;
          sizeBody = 12;
        };
      };
    };
  };
}

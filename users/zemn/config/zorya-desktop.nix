{ ... }:
{
  programs.zorya.settings = {
    bar.layouts = {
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
    notifications.monitor = "DP-3";
  };
}

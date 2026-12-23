{ ... }:
{
  programs.zorya.settings = {
    bar.layouts."eDP-1" = {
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
    notifications.monitor = "eDP-1";
  };
}

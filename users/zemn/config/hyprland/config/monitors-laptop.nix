{ lib, ... }:
{
  wayland.windowManager.hyprland.settings = {
    monitor = [
      {
        output = "eDP-1";
        mode = "preferred";
        position = "auto";
        scale = 2;
      }
      {
        output = "";
        mode = "preferred";
        position = "auto";
        scale = 1;
      }
    ];
    workspace_rule = map (i: {
      workspace = toString i;
      monitor = "eDP-1";
    }) (lib.range 1 10);
  };
}

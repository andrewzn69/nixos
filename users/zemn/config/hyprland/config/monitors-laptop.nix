{ lib, ... }:
{
  wayland.windowManager.hyprland.settings = {
    monitor = [
      {
        output = "eDP-1";
        mode = "preferred";
        position = "0x0";
        scale = 2;
      }
      {
        output = "";
        mode = "highres";
        position = "auto-center-up";
        scale = 1;
      }
    ];
    workspace_rule = map (i: {
      workspace = toString i;
      monitor = "eDP-1";
    }) (lib.range 1 10);
  };
}

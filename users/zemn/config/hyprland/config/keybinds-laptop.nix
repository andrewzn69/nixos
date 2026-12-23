{ lib, pkgs, ... }:
let
  inherit (lib.generators) mkLuaInline;
in
{
  home.packages = [ pkgs.brightnessctl ];
  wayland.windowManager.hyprland.settings.bind = [
    {
      _args = [
        "CTRL + SHIFT + 4"
        (mkLuaInline "hl.dsp.exec_cmd(\"grimblast copy area\")")
      ];
    }
    {
      _args = [
        "XF86MonBrightnessUp"
        (mkLuaInline "hl.dsp.exec_cmd(\"brightnessctl -e4 -n2 set 5%+\")")
        {
          locked = true;
          repeating = true;
        }
      ];
    }
    {
      _args = [
        "XF86MonBrightnessDown"
        (mkLuaInline "hl.dsp.exec_cmd(\"brightnessctl -e4 -n2 set 5%-\")")
        {
          locked = true;
          repeating = true;
        }
      ];
    }
  ];
}

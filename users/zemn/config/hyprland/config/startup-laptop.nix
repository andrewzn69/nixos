{ lib, ... }:
{
  wayland.windowManager.hyprland.settings = {
    on = {
      _args = [
        "hyprland.start"
        (lib.generators.mkLuaInline "function()
				  hl.exec_cmd(\"zorya\")
          hl.exec_cmd(\"systemctl --user restart hyprpaper\")
          hl.exec_cmd(\"zen-twilight\", { workspace = \"1 silent\" })
          hl.exec_cmd(\"beeper\", { workspace = \"2 silent\" })
          hl.exec_cmd(\"evolution\", { workspace = \"7 silent\" })
        end")
      ];
    };
  };
}

{ ... }:

{
  imports = [
    ./config/input.nix
    ./config/decoration.nix
    ./config/animations.nix
    ./config/layouts.nix
    ./config/devices.nix
    ./config/keybinds.nix
    ./config/windowrules.nix
    ./config/wallpaper.nix
    ./config/misc.nix
    ./config/hyprshade.nix
    ./config/polkit.nix
  ];

  wayland.windowManager.hyprland.enable = true;
  wayland.windowManager.hyprland.configType = "lua";
}

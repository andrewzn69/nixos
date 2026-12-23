{ nvim, ... }:
{
  home.sessionVariables.NVIM_THEME = "gruvbox";
  imports = [
    ./shell/home.nix
    ./config/xdg.nix
    ./config/git.nix
    ./config/theme

    ./config/hyprland
    ./config/hyprland/config/monitors-laptop.nix
    ./config/hyprland/config/startup-laptop.nix
    ./config/hyprland/config/wallpaper-laptop.nix
    ./config/hyprland/config/keybinds-laptop.nix
    ./config/hyprland/config/touchpad.nix

    ./config/zorya.nix
    ./config/zorya-laptop.nix

    nvim.homeModules.default
    ./config/browser
    ./config/browser/touchpad.nix
    ./config/rofi
    ./config/terminal
    ./config/jellyfin-mpv-shim.nix
    ./config/spotify
  ];
  terminal = "kitty";
  shell.default = "fish";
  shell.enabled = [ "fish" ];
  home.stateVersion = "25.11";
}

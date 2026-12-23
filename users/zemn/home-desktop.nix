{ nvim, ... }:

{
  home.sessionVariables.NVIM_THEME = "gruvbox";

  imports = [
    ./shell/home.nix
    ./config/xdg.nix
    ./config/git.nix
    ./config/theme

    ./config/hyprland
    ./config/hyprland/config/monitors-desktop.nix
    ./config/hyprland/config/startup-desktop.nix
    ./config/hyprland/config/wallpaper-desktop.nix

    ./config/zorya.nix
    ./config/zorya-desktop.nix

    nvim.homeModules.default
    ./config/browser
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

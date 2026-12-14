{ nvim, ... }:

{
  home.sessionVariables.NVIM_THEME = "gruvbox";

  imports = [
    ./shell/home.nix
    ./config/xdg.nix
    ./config/git.nix
    ./config/hyprland
    ./config/zorya.nix
    nvim.homeModules.default
    ./config/browser
    ./config/theme
    ./config/rofi
    ./config/terminal
    ./config/jellyfin-mpv-shim.nix
    ./config/spotify.nix
  ];

  terminal = "kitty";
  shell.default = "fish";
  shell.enabled = [ "fish" ];

  home.stateVersion = "25.11";
}

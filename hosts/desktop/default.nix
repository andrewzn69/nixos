{ user, ... }:

{
  imports = [
    ./boot.nix
    ./hardware.nix
    ./networking.nix
    ./disks.nix

    # shared
    ../../modules/agents
    ../../modules/base.nix
    ../../modules/shell
    ../../modules/tools.nix
    ../../modules/android.nix
    ../../modules/greeter.nix
    ../../modules/theme
    ../../users/${user}

    # desktop-specific
    ../../modules/hyprland
    ../../modules/audio.nix
    ../../modules/soundboard.nix
    ../../modules/gaming.nix
    ../../modules/remote-gaming/sunshine.nix
    ../../modules/openrgb.nix
    ../../modules/apps.nix
    ../../modules/file-browser
    ../../modules/fonts.nix
    ../../modules/emoji.nix
    ../../modules/keyring.nix
    ../../modules/gnupg.nix
    ../../modules/email.nix
    ../../modules/i2p.nix
  ];

  shells = [
    "fish"
    # "zsh"
  ];
  fileBrowser = "thunar";

  theme = {
    name = "crimson";
    variant = "dark";
  };

  emoji = "twemoji";

  remoteGaming = {
    apps = [ "gta6" ];
    monitor = "HDMI-A-1";
  };

  system.stateVersion = "25.11";
}

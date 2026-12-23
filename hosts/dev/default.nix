{ user, ... }:

{
  imports = [
    ./boot.nix
    ./hardware.nix
    ./disks.nix
    ./networking.nix
    ../../modules/base.nix
    ../../modules/shell
    ../../modules/tools.nix
    ../../modules/agents.nix
    ../../modules/languages.nix
    ../../modules/containers.nix
    ../../modules/infra.nix
    ../../modules/theme
    # ../../modules/android.nix
    ../../users/${user}
  ];

  # vm specific services
  services.qemuGuest.enable = true;
  services.spice-vdagentd.enable = true;

  shells = [ "fish" ];

  theme = {
    name = "crimson";
    variant = "dark";
  };

  system.stateVersion = "25.05";
}

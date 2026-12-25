{ config, lib, ... }:
{
  imports = [ ./apps.nix ];
  services.sunshine = {
    enable = true;
    applications.apps = lib.mapAttrsToList (_: app: {
      name = app.title;
      cmd = app.command;
    }) config.remoteGaming.selected;
  };
}

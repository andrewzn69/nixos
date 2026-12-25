{ config, lib, ... }:
{
  imports = [ ./apps.nix ];
  options.remoteGaming.monitor = lib.mkOption {
    type = lib.types.str;
    example = "DP-67";
    description = "Connector name of the monitor that Sunshine captures.";
  };
  config.services.sunshine = {
    enable = true;
    settings = {
      capture = "wlr";
      output_name = config.remoteGaming.monitor;
    };
    applications.apps = lib.mapAttrsToList (_: app: {
      name = app.title;
      cmd = app.command;
    }) config.remoteGaming.selected;
  };
}

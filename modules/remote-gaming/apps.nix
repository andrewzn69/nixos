{ config, lib, ... }:
let
  cfg = config.remoteGaming;
  appFiles = lib.filterAttrs (_: type: type == "regular") (builtins.readDir ./apps);
  available = lib.mapAttrs' (
    file: _: lib.nameValuePair (lib.removeSuffix ".nix" file) (import (./apps + "/${file}"))
  ) appFiles;
  appType = lib.types.submodule {
    options = {
      title = lib.mkOption { type = lib.types.str; };
      command = lib.mkOption { type = lib.types.str; };
    };
  };
in
{
  options.remoteGaming = {
    apps = lib.mkOption {
      type = lib.types.listOf (lib.types.enum (builtins.attrNames available));
      example = [ "gta6" ];
      description = "Apps from `modules/remote-gaming/apps` that this machine runs or opens.";
    };
    selected = lib.mkOption {
      type = lib.types.attrsOf appType;
      readOnly = true;
      description = "Title and command of each app in `remoteGaming.apps`. ";
    };
  };
  config.remoteGaming.selected = lib.getAttrs cfg.apps available;
}

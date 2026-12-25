{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.remoteGaming;
  host = lib.escapeShellArg cfg.host;
  mkCommand =
    name: app:
    pkgs.writeShellApplication {
      inherit name;
      runtimeInputs = [ pkgs.moonlight-qt ];
      text = ''
        case "''${1:-}" in
          play)
            moonlight stream --no-quit-after ${host} ${lib.escapeShellArg app.title}
            ;;
          stop)
            moonlight quit ${host}
            ;;
          *)
            echo "usage: ${name} play | stop" >&2
            exit 2
            ;;
        esac
      '';
    };
  mkLauncher =
    name: app:
    pkgs.makeDesktopItem {
      inherit name;
      desktopName = app.title;
      exec = "${name} play";
      icon = "moonlight";
      categories = [ "Game" ];
    };
in
{
  imports = [ ./apps.nix ];
  options.remoteGaming.host = lib.mkOption {
    type = lib.types.str;
    example = "192.168.0.67";
    description = "Address of the machine that runs Sunshine.";
  };
  config.environment.systemPackages = [
    pkgs.moonlight-qt
  ]
  ++ lib.mapAttrsToList mkCommand cfg.selected
  ++ lib.mapAttrsToList mkLauncher cfg.selected;
}

{ lib, pkgs, ... }:

let
  teamspeak6-client = pkgs.teamspeak6-client.overrideAttrs (
    old:
    lib.optionalAttrs (old.version == "6.0.0-beta5.2") {
      version = "6.0.0-beta5.3";
      src = pkgs.fetchurl {
        url = "https://web.archive.org/web/20261212135413/https://files.teamspeak-services.com/pre_releases/client/6.0.0-beta5.3/teamspeak-client.tar.xz";
        hash = "sha256-huSjPe8suSKbhvvaNLsRKYVfu76YcM6oIUGZFL83jTU=";
      };
    }
  );
in
{
  environment.systemPackages = builtins.filter (lib.meta.availableOn pkgs.stdenv.hostPlatform) (
    with pkgs;
    [
      # communication
      beeper
      kotatogram-desktop
      teamspeak6-client

      # media
      jellyfin-mpv-shim
      jellyfin-desktop
      mpv
      gimp
      xviewer

      # utilities
      qbittorrent
      gparted
      zathura
      yt-dlp
      # bitwarden-desktop # pulls in insecure/EOL electron-39.8.10
      scrcpy
      rustdesk
      obsidian
      monero-gui
    ]
  );
}

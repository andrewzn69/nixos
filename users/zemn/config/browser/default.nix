{
  zen-browser,
  firefox-addons,
  user-agents,
  pkgs,
  lib,
  ...
}:

let
  extensions = import ./config/extensions.nix;
in
{
  imports = [
    zen-browser.homeModules.twilight
    ./i2p.nix
  ];

  programs.zen-browser = {
    enable = true;

    policies = import ./config/policies.nix;

    profiles.default = {
      extensions = {
        packages = map (ext: firefox-addons.packages.${pkgs.stdenv.hostPlatform.system}.${ext}) (
          builtins.attrNames extensions
        );
        force = true;
        settings = lib.mapAttrs' (
          _name: value:
          lib.nameValuePair value.id {
            inherit (value) settings;
            force = true;
          }
        ) (lib.filterAttrs (_n: v: v ? settings && v.settings != { }) extensions);
      };
      search = import ./config/engines.nix { inherit pkgs; };
      settings = import ./config/settings.nix { inherit user-agents; };
    };
  };
}

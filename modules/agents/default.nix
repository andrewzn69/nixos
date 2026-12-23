{
  config,
  user,
  ...
}:

let
  agentsDir = "${config.home-manager.users.${user}.xdg.configHome}/agents";
in
{
  fileSystems.${agentsDir} = {
    device = "100.64.100.10:/storage/agents";
    fsType = "nfs";
    options = [
      "x-systemd.automount"
      "noauto"
      "x-systemd.idle-timeout=600"
      "nfsvers=4"
      "rw"
    ];
  };

  home-manager.users.${user} = {
    imports = [
      ./claude
      ./opencode.nix
    ];

    _module.args.agentsDir = agentsDir;
  };
}

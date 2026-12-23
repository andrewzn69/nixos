{
  lib,
  config,
  pkgs,
  ...
}:

let
  inherit (config.lib.file) mkOutOfStoreSymlink;

  claudeDir = "${config.xdg.configHome}/claude";
  tmpDir = "/tmp/claude";
  sessionRetentionHours = 72;
  historyRetentionHours = 12;

  # X keeps each dir as a link target, x also keeps a live session's shell snapshot
  tmpLinks = {
    jobs = "X";
    plans = "X";
    session-env = "X";
    shell-snapshots = "x";
    paste-cache = "X";
  };

  # claude never prunes its prompt history (of course) and tmpfiles cannot age a single file
  historyCleanup = pkgs.writeShellApplication {
    name = "claude-history-cleanup";
    runtimeInputs = [
      pkgs.coreutils
      pkgs.jq
    ];
    text = ''
      history="${claudeDir}/history.jsonl"
      [ -s "$history" ] || exit 0
      oldest=$(jq -Rn '[inputs | fromjson? | .timestamp] | min / 1000 | floor' "$history")
      if (( $(date +%s) - oldest > ${toString (historyRetentionHours * 3600)} )); then
        rm "$history"
      fi
    '';
  };
in
{
  home.sessionVariables = {
    CLAUDE_CODE_TMPDIR = tmpDir;
    CLAUDE_CODE_DEBUG_LOGS_DIR = "${tmpDir}/debug.txt";
  };

  xdg.configFile = lib.mapAttrs' (
    name: _: lib.nameValuePair "claude/${name}" { source = mkOutOfStoreSymlink "${tmpDir}/${name}"; }
  ) tmpLinks;

  systemd.user.tmpfiles.rules = [
    "d ${tmpDir} 0700 - - 1d"
    "e ${claudeDir}/projects - - - mM:${toString sessionRetentionHours}h"
  ]
  ++ lib.concatLists (
    lib.mapAttrsToList (name: exclude: [
      "d ${tmpDir}/${name} 0700 - -"
      "${exclude} ${tmpDir}/${name}"
    ]) tmpLinks
  );

  systemd.user.services.claude-history-cleanup = {
    Unit.Description = "Delete claude prompt history past its retention";
    Service = {
      Type = "oneshot";
      ExecStart = lib.getExe historyCleanup;
    };
  };

  systemd.user.timers.claude-history-cleanup = {
    Unit.Description = "Hourly claude prompt history cleanup";
    Timer = {
      OnCalendar = "hourly";
      Persistent = true;
    };
    Install.WantedBy = [ "timers.target" ];
  };
}

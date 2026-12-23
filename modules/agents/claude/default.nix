{
  lib,
  config,
  pkgs,
  agentsDir,
  claude-code-nix,
  ...
}:

let
  inherit (config.lib.file) mkOutOfStoreSymlink;

  claudeDir = "${config.xdg.configHome}/claude";

  links = {
    "CLAUDE.md" = "${agentsDir}/AGENTS.md";
    rules = "${agentsDir}/rules";
    skills = "${agentsDir}/skills";
    agents = "${agentsDir}/claude/agents";
    hooks = "${agentsDir}/claude/hooks";
    "settings.json" = "${agentsDir}/claude/settings.json";
    "keybindings.json" = "${agentsDir}/claude/keybindings.json";
    "claude-powerline.json" = "${agentsDir}/claude/claude-powerline.json";
  };
in
{
  imports = [
    ./cleanup.nix
    ./theme-colors.nix
  ];

  home.packages = [
    claude-code-nix.packages.${pkgs.stdenv.hostPlatform.system}.default
  ];

  home.sessionVariables = {
    CLAUDE_CONFIG_DIR = claudeDir;
    CLAUDE_CODE_PROJECT_DIR_NAME = "default";
    CLAUDE_CODE_DISABLE_FILE_CHECKPOINTING = "1";
    CLAUDE_CODE_DISABLE_NONESSENTIAL_TRAFFIC = "1";
    CLAUDE_CODE_DISABLE_AUTO_MEMORY = "1";
    CLAUDE_CODE_DISABLE_GIT_INSTRUCTIONS = "1";
    CLAUDE_CODE_HIDE_CWD = "1";
    CLAUDE_CODE_DISABLE_OFFICIAL_MARKETPLACE_AUTOINSTALL = "1";
    CLAUDE_CODE_DISABLE_ADVISOR_TOOL = "1";
    CLAUDE_CODE_DISABLE_REFUSAL_FALLBACK = "1";
    CLAUDE_CODE_DISABLE_WEB_FETCH = "1";
    CLAUDE_CODE_ENABLE_AWAY_SUMMARY = "0";
    CLAUDE_CODE_FORCE_TERMINAL_IMAGES = "1";
    CLAUDE_CODE_FORK_SUBAGENT = "0";
    CLAUDE_CODE_GLOB_NO_IGNORE = "false";
    CLAUDE_CODE_NATIVE_CURSOR = "1";
    CLAUDE_CODE_THINKING_DISPLAY_UPDATES = "false";
    CLAUDE_CODE_TMUX_TRUECOLOR = "1";
    DISABLE_AUTO_COMPACT = "1";
    DISABLE_DOCTOR_COMMAND = "1";
    DISABLE_EXTRA_USAGE_COMMAND = "1";
    DISABLE_INSTALL_GITHUB_APP_COMMAND = "1";
    DISABLE_UPGRADE_COMMAND = "1";
    DO_NOT_TRACK = "1";
    USE_BUILTIN_RIPGREP = "0";
  };

  xdg.configFile = lib.mapAttrs' (
    name: target: lib.nameValuePair "claude/${name}" { source = mkOutOfStoreSymlink target; }
  ) links;

  systemd.user.tmpfiles.rules = [ "z ${claudeDir} 0700 - -" ];
}

let
  tmpDir = "/tmp/opencode";
in
{
  home.sessionVariables = {
    OPENCODE_TOOL_OUTPUT_DIR = "${tmpDir}/tool-output";
  };

  programs.opencode = {
    enable = true;
  };

  systemd.user.tmpfiles.rules = [
    "d ${tmpDir} 0700 - - 1d"
  ];
}

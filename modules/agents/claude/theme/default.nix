{
  config,
  osConfig,
  ...
}:

let
  pluginDir = "claude/theme";
in
{
  xdg.configFile = {
    "${pluginDir}/.claude-plugin/plugin.json".text = builtins.toJSON {
      name = "theme";
      version = "0.1.0";
      description = "Chat colors from host theme";
    };
    "${pluginDir}/hooks/hooks.json".text = builtins.toJSON {
      modules = [ "./register.tsx" ];
    };
    "${pluginDir}/hooks/register.tsx".source = ./register.tsx;
    "${pluginDir}/colors.json".text = builtins.toJSON osConfig.theme.colors;
  };

  home.sessionVariables.CLAUDE_CODE_PLUGIN_DIRS = "${config.xdg.configHome}/${pluginDir}";
}

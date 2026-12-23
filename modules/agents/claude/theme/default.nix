{
  config,
  osConfig,
  pkgs,
  ...
}:

let
  pluginDir = "claude/theme";

  jsonFile = name: value: pkgs.writeText name (builtins.toJSON value);

  manifest = jsonFile "plugin.json" {
    name = "theme";
    version = "0.1.0";
    description = "Chat colors from host theme";
  };
  hooks = jsonFile "hooks.json" { modules = [ "./register.tsx" ]; };
  colors = jsonFile "colors.json" osConfig.theme.colors;

  # claude code won't load a hooks module linked from outside plugin dir
  plugin = pkgs.runCommand "claude-theme" { } ''
    mkdir -p $out/.claude-plugin $out/hooks
    cp ${manifest} $out/.claude-plugin/plugin.json
    cp ${hooks} $out/hooks/hooks.json
    cp ${./register.tsx} $out/hooks/register.tsx
    cp ${colors} $out/colors.json
  '';
in
{
  xdg.configFile.${pluginDir}.source = plugin;
  home.sessionVariables.CLAUDE_CODE_PLUGIN_DIRS = "${config.xdg.configHome}/${pluginDir}";
}

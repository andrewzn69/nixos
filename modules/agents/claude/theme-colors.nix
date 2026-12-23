{
  osConfig,
  ...
}:

{
  xdg.configFile."claude/theme-colors.json".text = builtins.toJSON osConfig.theme.colors;
}

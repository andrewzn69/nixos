{ config, lib, ... }:

let
  cfg = config.theme;

  hsl = import ./hsl.nix { inherit lib; };
  palette = import ./expand-palette.nix { inherit lib hsl; };
  syntax = import ./resolve-syntax.nix { inherit lib; };
  ui = import ./resolve-ui.nix { inherit lib; };

  nixFilesIn =
    dir:
    let
      entries = builtins.readDir dir;
      nixFiles = lib.filterAttrs (file: type: type == "regular" && lib.hasSuffix ".nix" file) entries;
    in
    lib.mapAttrs' (
      file: _: lib.nameValuePair (lib.removeSuffix ".nix" file) (dir + "/${file}")
    ) nixFiles;

  systemArguments = {
    inherit
      lib
      palette
      syntax
      ui
      ;
  };

  systems = lib.mapAttrs (_: file: import file systemArguments) (nixFilesIn ./systems);
  themes = lib.mapAttrs (_: import) (nixFilesIn ./themes);

  theme = themes.${cfg.name};
  system = systems.${theme.system};
  authored = theme.${cfg.variant};
  converted = system.toTinted8 cfg.variant authored;

  flatten = lib.concatMapAttrs (
    name: value:
    if lib.isAttrs value then
      lib.mapAttrs' (key: lib.nameValuePair "${name}.${key}") (flatten value)
    else
      { ${name} = value; }
  );

  authoredKeys = flatten authored;
  missing = lib.subtractLists (builtins.attrNames authoredKeys) system.required;
  unknown = lib.subtractLists (system.required ++ system.optional) (builtins.attrNames authoredKeys);
  invalid = builtins.attrNames (lib.filterAttrs (_: value: !hexColor.check value) authoredKeys);

  hexColor = lib.types.strMatching "#[0-9A-Fa-f]{6}";
  colorOption = lib.mkOption { type = hexColor; };
in
{
  options.theme = {
    name = lib.mkOption {
      type = lib.types.enum (builtins.attrNames themes);
      example = "catpuccin";
      description = "Theme from `modules/theme/themes` that every app uses.";
    };

    variant = lib.mkOption {
      type = lib.types.enum [
        "dark"
        "light"
      ];
      example = "light";
      description = "Dark or light variant of selected theme.";
    };

    colors = lib.mkOption {
      type = lib.types.submodule {
        options = {
          palette = lib.genAttrs palette.names (
            _:
            lib.genAttrs [
              "normal"
              "bright"
              "dim"
            ] (_: colorOption)
          );
          syntax = syntax.nest (lib.genAttrs syntax.roles (_: colorOption));
          ui = lib.mapAttrsRecursive (_: _: { default = colorOption; }) ui.defaults;
        };
      };
      readOnly = true;
      description = "Tinted8 palette, syntax and ui colors of selected theme and variant.";
    };
  };

  config = {
    assertions =
      let
        label = "theme `${cfg.name}`";
        knownSystem = systems ? ${theme.system or ""};
        hasVariant = theme ? ${cfg.variant};
        list = lib.concatStringsSep ", ";
      in
      [
        {
          assertion = knownSystem;
          message = "${label} needs `system` set to one of ${list (builtins.attrNames systems)}";
        }
        {
          assertion = hasVariant;
          message = "${label} has no ${cfg.variant} variant";
        }
      ]
      ++ lib.optionals (knownSystem && hasVariant) [
        {
          assertion = missing == [ ];
          message = "${label} is missing ${list missing}";
        }
        {
          assertion = unknown == [ ];
          message = "${label} has unknown keys ${list unknown}";
        }
        {
          assertion = invalid == [ ];
          message = "${label} needs #RRGGBB colors at ${list invalid}";
        }
      ];

    theme.colors =
      let
        expandedPalette = palette.expand converted.palette;
        resolvedSyntax = syntax.resolve cfg.variant expandedPalette (flatten (converted.syntax or { }));
        resolvedUi = ui.resolve cfg.variant expandedPalette (flatten (converted.ui or { }));
      in
      {
        palette = expandedPalette;
        syntax = resolvedSyntax;
        ui = resolvedUi;
      };
  };
}

{
  config,
  lib,
  pkgs,
  ...
}:

let
  # not packaged in nixpkgs
  apple-color-emoji = pkgs.stdenvNoCC.mkDerivation (finalAttrs: {
    pname = "apple-color-emoji";
    # renovate: datasource=github-releases depName=samuelngs/apple-emoji-linux versioning=regex:(?<patch>\d{8})
    version = "macos-26-20260722-484daf4e";

    src = pkgs.fetchurl {
      url = "https://github.com/samuelngs/apple-emoji-linux/releases/download/${finalAttrs.version}/AppleColorEmoji-Linux.ttf";
      hash = "sha256-43x69iZaxKCvbVe8ZehhCad22ZZug0MzRVf2PaSCUW8=";
    };

    dontUnpack = true;

    installPhase = ''
      runHook preInstall
      install -Dm644 "$src" $out/share/fonts/truetype/AppleColorEmoji.ttf
      runHook postInstall
    '';
  });

  emojiFonts = {
    apple = {
      name = "Apple Color Emoji";
      package = apple-color-emoji;
    };

    twemoji = {
      name = "Twitter Color Emoji";
      package = pkgs.twitter-color-emoji;
    };
  };

  selected = emojiFonts.${config.emoji};
in
{
  options.emoji = lib.mkOption {
    type = lib.types.enum (builtins.attrNames emojiFonts);
    example = "twemoji";
    description = "Emoji font that apps use by default.";
  };

  config.fonts = {
    packages = [ selected.package ];
    fontconfig.defaultFonts.emoji = [ selected.name ];
  };
}

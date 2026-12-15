{ pkgs, spicetify-nix, ... }:

let
  spicePkgs = spicetify-nix.legacyPackages.${pkgs.stdenv.hostPlatform.system};

  # spotify draws its window buttons natively, its ui client can hide them
  hideWindowControls = {
    name = "hide-window-controls.js";
    src = pkgs.writeTextDir "hide-window-controls.js" ''
      (async function hideWindowControls() {
        // extensions start before spicetify finishes loading platform apis
        while (!window.Spicetify?.Platform?.ControlMessageAPI?._updateUiClient) {
          await new Promise((resolve) => setTimeout(resolve, 100));
        }

        Spicetify.Platform.ControlMessageAPI._updateUiClient.setButtonsVisibility({
          showButtons: false,
        });
      })();
    '';
  };
in
{
  programs.spicetify.enabledExtensions = with spicePkgs.extensions; [
    fullAlbumDate
    adblock
    volumePercentage
    aiBandBlocker
    hideWindowControls
  ];
}

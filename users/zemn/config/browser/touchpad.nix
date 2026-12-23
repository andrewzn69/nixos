{ ... }:
{
  # zen multiplies touchpad scroll by this and by screen scale, its default scrolls too fast
  programs.zen-browser.profiles.default.settings."apz.gtk.pangesture.pixel_delta_mode_multiplier" =
    "5";
}

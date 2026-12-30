{ lib, ... }:

# Carries over the old i3 look. Stylix also themes sway, hence the mkForce.
# Delete `colors` and `fonts` here to get the Stylix gruvbox theme instead.

let
  darkText = "#000000";
  darkOrange = "#572100";
  lightOrange = "#8A3500";

  # border, background, text, indicator, childBorder
  mkColors = border: background: text: indicator: childBorder:
    { inherit border background text indicator childBorder; };

  border = {
    border = 3;
    titlebar = false;
  };
in
{
  home-manager.sharedModules = [
    {
      wayland.windowManager.sway.config = {
        window = border;
        floating = border;

        fonts = lib.mkForce {
          names = [ "Hack Nerd Font Mono" ];
          style = "Extra Bold";
          size = 8.0;
        };

        colors = lib.mkForce {
          background = darkText;
          focused = mkColors darkOrange lightOrange darkText darkOrange darkOrange;
          focusedInactive = mkColors darkText darkText "#ffffff" darkText darkText;
          unfocused = mkColors darkText darkText "#888888" darkText darkText;
          urgent = mkColors "#2f343a" "#900000" "#ffffff" "#900000" "#900000";
          placeholder = mkColors darkText "#0c0c0c" "#ffffff" darkText "#0c0c0c";
        };
      };
    }
  ];
}

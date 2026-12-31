{ lib, ... }:

let
  monLeft = "HDMI-A-2";
  monCenter = "DP-1";
  monRight = "HDMI-A-1";
  wsAssignments = {
    "7: Q" = "${monLeft}";
    "8: W" = "${monLeft}";
    "9: E" = "${monLeft}";
    "10: R" = "${monLeft}";
    "11: T" = "${monLeft}";

    "1: Main" = "${monCenter}";
    "2: A" = "${monCenter}";
    "3: S" = "${monCenter}";
    "4: D" = "${monCenter}";
    "5: F" = "${monCenter}";
    "6: G" = "${monCenter}";

    "12: Y" = "${monRight}";
    "13: U" = "${monRight}";
    "14: I" = "${monRight}";
    "15: O" = "${monRight}";
    "16: P" = "${monRight}";
  };
  assignmentsFor = ws: output: {
    workspace = "${ws}";
    output = "${output}";
  };
in
{
  imports = 
    [
      ../../modules/features/sway
    ];

  my.sway = {
    primaryOutput = monCenter;
    idle.blankAfter = 300;
  };

  home-manager.sharedModules = [
    ({ config, ... }:
    let
      mod = config.wayland.windowManager.sway.config.modifier;
    in
    {
      programs.rofi.settings.m = monCenter;

      wayland.windowManager.sway.config = {
        keybindings = {
          # move workspaces between monitors
          "${mod}+Control+space" = "move workspace to output ${monCenter}";
          "${mod}+Control+q" = "move workspace to output ${monLeft}";
          "${mod}+Control+y" = "move workspace to output ${monRight}";
        };

        # open the expected workspace on each monitor, ending on the center one
        startup = [
          { command = "swaymsg 'workspace 7: Q; workspace 12: Y; workspace 1: Main'"; }
        ];

        output = {
          "${monLeft}" = {
            # Left
            scale = "1";
            position = "0 0";
            mode = "1920x1080@60Hz";
            transform = "90";
          };
          "${monCenter}" = {
            # Center
            scale = "1.25";
            position = "1080 0";
            mode = "3840x2160@60Hz";
          };
          "${monRight}" = {
            # Right
            scale = "1";
            position = "4152 0";
            mode = "1920x1080@60Hz";
          };
        };

        workspaceOutputAssign = 
          lib.mapAttrsToList assignmentsFor wsAssignments;
      };
    })
  ];
}

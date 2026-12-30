{ lib, ... }:

{
  home-manager.sharedModules = [
    ({ config, ... }:
      let
        mod = config.wayland.windowManager.sway.config.modifier;
        workspaces = {
          q = "7: Q";
          w = "8: W";
          e = "9: E";
          r = "10: R";
          t = "11: T";
          y = "12: Y";
          u = "13: U";
          i = "14: I";
          o = "15: O";
          p = "16: P";
          space = "1: Main";
          a = "2: A";
          s = "3: S";
          d = "4: D";
          f = "5: F";
          g = "6: G";
          z = "Z";
          x = "X";
          c = "C";
          v = "V";
          b = "B";
          n = "N";
          m = "M";
          comma = "Comma";
          period = "Period";
          slash = "Slash";
          "1" = "1";
          "2" = "2";
          "3" = "3";
          "4" = "4";
          "5" = "5";
          "6" = "6";
          "7" = "7";
          "8" = "8";
          "9" = "9";
          "0" = "10";
        };
        bindingsFor = key: name: {
          "${mod}+${key}" = "workspace ${name}";
          "${mod}+Shift+${key}" = "move container to workspace ${name}; workspace ${name}";
        };
      in
      {
        wayland.windowManager.sway.config.keybindings =
          lib.concatMapAttrs bindingsFor workspaces;
      })
  ];
}

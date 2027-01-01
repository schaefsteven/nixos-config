{ config, pkgs, lib, ... }:

let
  primary = config.my.sway.primaryOutput;
in
{
  home-manager.sharedModules = [
    ({ config, ...}: {
      home.packages = with pkgs; [
        rofi-calc
          rofi-power-menu
          rofimoji
      ];

      programs.rofi = {
        enable = true;
        plugins = [ pkgs.rofimoji pkgs.rofi-calc ];
        settings = {
          combi-modi = "drun,emoji:rofimoji";
          combi-display-format = "{mode}: {text}";
          scroll-method = 1;
          m = lib.mkIf (primary != null) primary;
          font = lib.mkForce "mono 20";
          modi = "combi,calc,emoji:rofimoji,power:rofi-power-menu";
          display-combi = "🚀: ";
          display-calc = "🧮: ";
        };
        theme = let
          inherit (config.lib.formats.rasi) mkLiteral;
        in {
          "#entry" = {
            placeholder = "beep boop...";
            placeholder-color = mkLiteral "rgba(255,255,255,0.1)";
          };
          "#window" = {
            padding = mkLiteral "0.3em";
            border = mkLiteral "0.05em";
          };
        };
      };

      home.file.".config/rofimoji.rc" = {
        text = ''
          action = copy
          max-recent = 0
          '';
      };
    })
  ];
}

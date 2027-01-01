{ config, lib, ... }:

let
  primary = config.my.sway.primaryOutput;
in
{
  home-manager.sharedModules = [
    {
      services.dunst = {
        enable = true;
        settings.global = lib.mkIf (primary != null) {
          monitor = primary;
        };
      };
    }
  ];
}

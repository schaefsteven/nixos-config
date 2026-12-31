{ lib, ... }:

{
  imports = 
    [
      ../../modules/features/sway
    ];

  my.sway = {
    idle.blankAfter = 180;
    # idle.lockAfter = 600;
  };

  home-manager.sharedModules = [
    {
      wayland.windowManager.sway.config = {
        output."eDP-1" = {
          scale = "1.5";
        };

        startup = [
          { command = "swaymsg 'workspace 1: Main'"; }
        ];

      };
    }
  ];
}

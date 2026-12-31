{ lib, ... }:

{
  imports = 
    [
      ../../modules/features/sway
    ];

  my.sway = {
    idle.blankAfter = 180;
    idle.lockAfter = 600;
  };

  home-manager.sharedModules = [
  ];
}

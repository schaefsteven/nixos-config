{ config, pkgs, ... }:

# todo: 
# programs.alacritty.settings.font.size = lib.mkForce 8;

{
  networking.hostName = "brahe";

  # Should not change after install
  system.stateVersion = "24.05";
  home-manager.users.${config.my.user.name}.home.stateVersion = "24.05";

  imports =
    [ 
      ./hardware-configuration.nix
      ./bootloader.nix
      ./sway.nix

      # Roles
      ../../modules/roles/base.nix
      ../../modules/roles/dev.nix
      ../../modules/roles/workstation.nix

      # Features
      ../../modules/features/minecraft-client.nix
    ];

  environment.systemPackages = with pkgs; [
    framework-tool
  ];

}

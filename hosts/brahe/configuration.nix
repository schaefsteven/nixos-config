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

  services.fwupd.enable = true; # firmware updates
  zramSwap.enable = true;
  hardware.bluetooth.enable = true;

  # TODO: add the nixos-hardware Framework module. Find the model with
  # `cat /sys/class/dmi/id/product_name`

  environment.systemPackages = with pkgs; [
    framework-tool
  ];

}

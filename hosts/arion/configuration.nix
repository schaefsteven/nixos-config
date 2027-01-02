{ config, pkgs, self, ... }:

{
  networking.hostName = "arion";

  # Should not change after install
  system.stateVersion = "23.11";
  home-manager.users.${config.my.user.name}.home.stateVersion = "24.05";

  imports =
    [ 
      ./hardware-configuration.nix
      ./additional-hardware.nix
      ./bootloader.nix
      ./sway.nix

      # Roles
      ../../modules/roles/base.nix
      ../../modules/roles/dev.nix
      ../../modules/roles/workstation.nix

      # Features
      ../../modules/features/minecraft-client.nix
      ../../modules/features/motu-cuemix.nix
      ../../modules/features/steam.nix
      ../../modules/features/unified-remote.nix
      ../../modules/features/docker.nix
      ../../modules/features/llama-cpp.nix
    ];

  # big-launcher (for testing)
  environment.systemPackages = with pkgs; [
    self.packages.${pkgs.stdenv.hostPlatform.system}.big-launcher
  ];

}

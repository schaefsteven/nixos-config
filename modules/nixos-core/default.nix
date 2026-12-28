{ config, pkgs, inputs, lib, ... }:

{
  imports = [
    ./docker.nix
    ./flatpak.nix
    # ./main-user-core.nix
    ./udisks2.nix
  ];

  # core system packages
  environment.systemPackages = with pkgs; [
    base16-schemes # for use with stylix
    cifs-utils # for mounting NAS, etc
    pciutils
    pulseaudio
    usbutils # lsusb
    xdotool
    xorg.xmodmap # I just can't quit you

    # tools for identifying keycodes and keysyms
    evtest
    xorg.xev

  ];

  # OBS virtual camera
  boot.extraModulePackages = with config.boot.kernelPackages; [
    v4l2loopback
  ];
  boot.extraModprobeConfig = ''
    options v4l2loopback devices=1 video_nr=1 card_label="OBS Cam" exclusive_caps=1
  '';
  security.polkit.enable = true;

  # fonts
  fonts.packages = [ pkgs.google-fonts ] ++ builtins.filter lib.attrsets.isDerivation (builtins.attrValues pkgs.nerd-fonts);

  # git use ssh key
  # programs.ssh.extraConfig = ''
    # Host git
      # User git
      # IdentityFile /home/usr/.ssh/id_rsa
  # '';

  programs.xfconf.enable = true; # need this for thunar preferences to work

  services.printing = {
    enable = true;
    cups-pdf.enable = true;
  };


}

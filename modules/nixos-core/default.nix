{ config, pkgs, inputs, lib, ... }:

{
  imports = [
    ./docker.nix
    ./flatpak.nix
    ./udisks2.nix
  ];

  # core system packages
  environment.systemPackages = with pkgs; [
    base16-schemes # for use with stylix
    pulseaudio
    xorg.xmodmap # I just can't quit you

    # tools for identifying keycodes and keysyms
    evtest
    xorg.xev

  ];

  # fonts
  fonts.packages = [ pkgs.google-fonts ] ++ builtins.filter lib.attrsets.isDerivation (builtins.attrValues pkgs.nerd-fonts);

  programs.xfconf.enable = true; # need this for thunar preferences to work


}

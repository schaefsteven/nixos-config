{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    thunar
  ];

  programs.xfconf.enable = true; # need this for thunar preferences to work

}

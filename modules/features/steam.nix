{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    base16-schemes
  ];

  programs.steam = {
    enable = true;
    extraCompatPackages = [ pkgs.proton-ge-bin ];
  };
}

{ pkgs, ... }:

{
  imports = 
    [
    ];

  environment.systemPackages = with pkgs; [
    nodejs_24
  ];

}

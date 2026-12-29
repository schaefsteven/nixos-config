{ pkgs, ... }:

{
  imports = 
    [
    ];

  environment.systemPackages = with pkgs; [
    nodejs_22
  ];

}

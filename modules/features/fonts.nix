{ pkgs, lib, ... }:

{
  fonts.packages = [ pkgs.google-fonts ] ++ builtins.filter lib.attrsets.isDerivation (builtins.attrValues pkgs.nerd-fonts);
}

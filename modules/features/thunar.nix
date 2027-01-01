{ ... }:

{
  programs.thunar.enable = true;
  services.gvfs.enable = true; # trash and network locations
  services.tumbler.enable = true; # image thumbnails
}

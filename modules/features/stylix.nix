{ pkgs, ... }:

{
  # color schemes themes
  stylix = { 
    enable = true;
    base16Scheme = "${pkgs.base16-schemes}/share/themes/gruvbox-dark-medium.yaml";
    image = ../../assets/jwst-gruvbox.jpg;
    imageScalingMode = "center";
    cursor = {
      package = pkgs.quintom-cursor-theme;
      name = "Quintom_Snow";
      size = 24;
    };
  };

  home-manager.sharedModules = [
    {
      stylix.targets = {
        firefox = {
          profileNames = [ "Original profile" ];
        };
      };
    }
  ];
}

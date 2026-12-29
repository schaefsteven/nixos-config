{ pkgs, ... }:

{
  home-manager.sharedModules = [
  {
    programs.btop = {
      enable = true;
      package = pkgs.btop-rocm;
      settings = {
        # color_theme = "gruvbox_material_dark";
        theme_background = false;
        update_ms = 500;
        vim_keys = true;
      };
    };
  }
  ];
}

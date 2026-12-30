{ ... }:

{
  imports = 
    [
      ./keybindings.nix
      ./workspaces.nix
    ];

  programs.sway.enable = true;

  home-manager.sharedModules = [
    {
      wayland.windowManager.sway = {
        enable = true;
        package = null;
        config = {
          modifier = "Mod4";
          terminal = "alacritty";
        };
      };
    }
  ];
}

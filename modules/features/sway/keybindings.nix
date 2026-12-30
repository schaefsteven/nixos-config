{ config, ... }:

{
  home-manager.sharedModules = [
    ({ config, ... }: {
      wayland.windowManager.sway.config.keybindings = 
        let
          mod = config.wayland.windowManager.sway.config.modifier;
          alt = "Mod1";
        in
        {
          "${mod}+semicolon" = "exec alacritty";
          "${mod}+Return" = ''exec rofi -show combi -modi "calc#combi"'';

          "${mod}+${alt}+q" = "kill";
          "${mod}+${alt}+c" = "reload";
          "${mod}+${alt}+e" = "exec swaynag -t warning -m 'Exit Sway?' -B 'Yes' 'swaymsg exit'";

          "${mod}+h" = "focus left";
          "${mod}+j" = "focus down";
          "${mod}+k" = "focus up";
          "${mod}+l" = "focus right";
          "${mod}+Shift+h" = "move left";
          "${mod}+Shift+j" = "move down";
          "${mod}+Shift+k" = "move up";
          "${mod}+Shift+l" = "move right";

          "${mod}+${alt}+f" = "floating toggle";
          "${mod}+${alt}+w" = "layout tabbed";
          "${mod}+${alt}+s" = "layout toggle split";
          "${mod}+${alt}+v" = "split h";
          "${mod}+${alt}+x" = "split v";
          "${mod}+${alt}+j" = "mode resize";
        };
    })
  ];
}

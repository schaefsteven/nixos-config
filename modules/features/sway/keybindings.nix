{ pkgs, lib, ... }:

# Get focused output name
# swaymsg -t get_outputs | jq '.[] | select(.focused) | .name'

let
  screenshot = import ./screenshot.nix { inherit pkgs; };

  # The files in scripts/, built with their dependencies (and shellchecked)
  script = name: runtimeInputs: pkgs.writeShellApplication {
    inherit name runtimeInputs;
    text = builtins.readFile (../../../scripts + "/${name}");
  };
  volNotif = script "vol-notif" (with pkgs; [ pulseaudio dunst gawk gnugrep findutils ]);
  volChange = script "vol-change" (with pkgs; [ pulseaudio gawk gnugrep volNotif ]);
  briChange = script "bri-change" (with pkgs; [ brightnessctl dunst gawk ]);

  # XWayland window, so the title rule in default.nix can float it
  showKeymap = pkgs.writeShellScript "keymap-show" ''
    ${pkgs.procps}/bin/pgrep -f 'title ss-keymap-overlay' >/dev/null && exit 0
    exec ${pkgs.feh}/bin/feh --title ss-keymap-overlay ${../../../assets/keymap-overlay.png}
  '';
  hideKeymap = pkgs.writeShellScript "keymap-hide" ''
    ${pkgs.procps}/bin/pkill -f 'title ss-keymap-overlay'
  '';

  homeAssistant = id:
    "exec ${pkgs.curl}/bin/curl --data '' http://192.168.1.9:8123/api/webhook/${id}";
in
{
  home-manager.sharedModules = [
    ({ config, ... }:
      let
        mod = config.wayland.windowManager.sway.config.modifier;
        alt = "Mod1";
      in
      {
        wayland.windowManager.sway.config = {
          keybindings = {
            # Launchers
            "${mod}+semicolon" = "exec alacritty";
            "${mod}+Return" = ''exec rofi -show combi -modi "calc#combi" -calc-command "echo -n '{result}' | wl-copy" -automatic-save-to-history'';
            "${mod}+${alt}+p" = ''exec rofi -show power -modi "power:rofi-power-menu --choices=shutdown/reboot/suspend/logout"'';

            # Session
            "${mod}+${alt}+q" = "kill";
            "${mod}+${alt}+c" = "reload";
            "${mod}+${alt}+e" = "exec swaynag -t warning -m 'Exit Sway?' -B 'Yes' 'swaymsg exit'";

            # Focus
            "${mod}+h" = "focus left";
            "${mod}+j" = "focus down";
            "${mod}+k" = "focus up";
            "${mod}+l" = "focus right";
            "${mod}+Left" = "focus left";
            "${mod}+Down" = "focus down";
            "${mod}+Up" = "focus up";
            "${mod}+Right" = "focus right";
            "${mod}+${alt}+space" = "focus mode_toggle";
            "${mod}+${alt}+a" = "focus parent";
            "${mod}+${alt}+d" = "focus child";

            # Move
            "${mod}+Shift+h" = "move left 40px";
            "${mod}+Shift+j" = "move down 40px";
            "${mod}+Shift+k" = "move up 40px";
            "${mod}+Shift+l" = "move right 40px";
            "${mod}+Shift+Left" = "move left";
            "${mod}+Shift+Down" = "move down";
            "${mod}+Shift+Up" = "move up";
            "${mod}+Shift+Right" = "move right";

            # Layout
            "${mod}+${alt}+f" = "floating toggle";
            "${mod}+${alt}+w" = "layout tabbed";
            "${mod}+${alt}+s" = "layout toggle split";
            "${mod}+${alt}+v" = "split h";
            "${mod}+${alt}+x" = "split v";
            "${mod}+${alt}+j" = "mode resize";

            # Scratchpad
            "${mod}+Shift+minus" = "move scratchpad";
            "${mod}+minus" = "scratchpad show";

            # Screenshot
            "Print" = "exec ${screenshot}";
            "Shift+Print" = "exec ${screenshot} --edit";
            "Ctrl+Print" = "exec ${screenshot} --focused-output";
            "Ctrl+Shift+Print" = "exec ${screenshot} --focused-output --edit";

            # Keymap overlay, shown while held
            "--no-repeat ${mod}+Escape" = "exec ${showKeymap}";
            "--release ${mod}+Escape" = "exec ${hideKeymap}";

            # Home Assistant office lights
            "${mod}+Control+l" = homeAssistant "-f9oX9IgzGhAskeNItpIuTfUG";
            "${mod}+Control+p" = homeAssistant "-sRERxltBj74R-hIwjTMgouq5";

            # Media, volume, brightness
            "XF86AudioPlay" = "exec playerctl play-pause";
            "XF86AudioNext" = "exec playerctl next";
            "XF86AudioPrev" = "exec playerctl previous";
            "XF86AudioRaiseVolume" = "exec ${lib.getExe volChange} +3";
            "XF86AudioLowerVolume" = "exec ${lib.getExe volChange} -3";
            "XF86AudioMute" = "exec ${pkgs.pulseaudio}/bin/pactl set-sink-mute @DEFAULT_SINK@ toggle && ${lib.getExe volNotif}";
            "XF86AudioMicMute" = "exec pactl set-source-mute @DEFAULT_SOURCE@ toggle";
            "XF86MonBrightnessUp" = "exec ${lib.getExe briChange} 5%+";
            "XF86MonBrightnessDown" = "exec ${lib.getExe briChange} 5%-";
          };

          modes.resize = {
            "h" = "resize shrink width 10 px or 10 ppt";
            "j" = "resize shrink height 10 px or 10 ppt";
            "k" = "resize grow height 10 px or 10 ppt";
            "l" = "resize grow width 10 px or 10 ppt";
            "Left" = "resize shrink width 10 px or 10 ppt";
            "Down" = "resize grow height 10 px or 10 ppt";
            "Up" = "resize shrink height 10 px or 10 ppt";
            "Right" = "resize grow width 10 px or 10 ppt";
            "Return" = "mode default";
            "Escape" = "mode default";
            "${mod}+${alt}+j" = "mode default";
          };
        };
      })
  ];
}

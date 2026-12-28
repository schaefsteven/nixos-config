{ pkgs, ... }:

{
  environment.systemPackages = [ pkgs.waybar ];

  environment.etc."xdg/waybar/config.jsonc".text = builtins.toJSON {
    position = "bottom";
    ipc = true;

    modules-left = [ "sway/workspaces" "sway/mode" ];
    modules-center = [ "sway/window" ];
    modules-right = [ "network" "pulseaudio" "battery" "clock" "tray" ];

    # truncate long titles so they don't crowd the bar
    "sway/window".max-length = 60;

    pulseaudio.format = "VOL {volume}%";
    battery.format = "BAT {capacity}%";
    clock.format = "{:%a %b %d  %H:%M}";
  };
}

{ lib, ... }:


let
  # set which config files and what order here.
  swayConfigFiles = [
    ../../configs/i3/core
    ../../configs/i3/workspaces
    ../../configs/i3/default-appearance
    ../../configs/i3/applications
  ];
in {

  imports = [ ./waybar.nix ];

  # concat and apply the config files
  environment.etc."sway/config".text = lib.concatStringsSep "\n" (
    map builtins.readFile swayConfigFiles
    # loads NixOS's own snippet, which passes the session
    # environment to systemd and D-Bus
    ++ [ "include /etc/sway/config.d/*" ]
  );
}

{ config, lib, pkgs, ... }:

let
  cfg = config.my.sway.idle;

  swaymsg = "${pkgs.sway}/bin/swaymsg";
  lock = "${pkgs.swaylock}/bin/swaylock -f -c 000000";

  seconds = description: lib.mkOption {
    type = lib.types.nullOr lib.types.ints.positive;
    default = null;
    inherit description;
  };
in
{
  options.my.sway.idle = {
    blankAfter = seconds "Idle seconds before the screens turn off.";
    lockAfter = seconds "Idle seconds before locking. Also locks before suspend.";
    suspendAfter = seconds "Idle seconds before suspending.";
  };

  config.home-manager.sharedModules = [
    {
      services.swayidle = {
        enable = true;

        timeouts =
          lib.optional (cfg.blankAfter != null) {
            timeout = cfg.blankAfter;
            command = ''${swaymsg} "output * power off"'';
            resumeCommand = ''${swaymsg} "output * power on"'';
          }
          ++ lib.optional (cfg.lockAfter != null) {
            timeout = cfg.lockAfter;
            command = lock;
          }
          ++ lib.optional (cfg.suspendAfter != null) {
            timeout = cfg.suspendAfter;
            command = "${pkgs.systemd}/bin/systemctl suspend";
          };

        events.before-sleep = lib.mkIf (cfg.lockAfter != null) lock;
      };
    }
  ];
}

{ config, lib, pkgs, ... }:

let
  primary = config.my.sway.primaryOutput;

  common = {
    position = "bottom";
    ipc = true; # follow sway's bar mode, so the bar shows while Mod is held
    modules-left = [ "sway/workspaces" "sway/mode" ];
    modules-center = [ "sway/window" ];

    "sway/window".max-length = 80;

    "sway/workspaces" = {
      disable-scroll = true;
      format = "{value}";
    };
    "custom/hostname" = {
      exec = "hostname";
      interval = "once";
    };
  };

  mainBar = common // {
    modules-right = [
      "battery"
      "clock#time"
      "clock#date"
      "custom/hostname"
      "custom/ip"
      "tray"
    ];

    # hidden automatically on machines without a battery
    battery = {
      interval = 5;
      format = "{capacity}% {icon}";
      format-charging = "⚡{capacity}% {icon}";
      format-icons = [ "█" "██" "███" "████" "█████" ];
      states = {
        warning = 30;
        critical = 10;
      };
    };
    "clock#time" = {
      interval = 1;
      format = "{:%I : %M : %S}";
      tooltip = false;
    };
    "clock#date" = {
      interval = 30;
      format = "{:%a %Y/%m/%d}";
      tooltip-format = "<tt>{calendar}</tt>";
    };
    "custom/ip" = {
      exec = ''ip -4 route get 1.1.1.1 | grep -oP "src \K\S+"'';
      interval = 30;
    };
    tray.spacing = 6;
  };

  otherBar = common // {
    modules-right = [ "custom/hostname" ];
  };

  bars =
    if primary == null then
      [ mainBar ]
    else
      [
        (mainBar // { output = primary; })
        (otherBar // { output = [ "!${primary}" "*" ]; })
      ];
in
{
  home-manager.sharedModules = [
    {
      stylix.targets.waybar.enable = false; # style.css below replaces it

      programs.waybar = {
        enable = true;
        # sway starts waybar (see `bars` below), so no systemd service
        settings = bars;
        style = ''
          * {
            font-family: "Hack Nerd Font Mono";
            font-weight: 800;
            font-size: 10pt;
            border: none;
            border-radius: 0;
            min-height: 0;
          }

          window#waybar {
            background: #181818;
            color: #D5C4A1;
          }

          #workspaces button {
            padding: 2px 6px;
            margin-right: 1px;
            background: #2E323C;
            color: #D5C4A1;
            border: 1px solid #2E323C;
            box-shadow: none;
            text-shadow: none;
          }
          #workspaces button.visible {
            background: #9E8C81;
            border-color: #9E8C81;
            color: #000000;
          }
          #workspaces button.focused {
            background: #8A3500;
            border-color: #8A3500;
            color: #000000;
          }
          #workspaces button.urgent {
            border-color: #FF0000;
          }

          #mode {
            padding: 0 8px;
            background: #900000;
            color: #ffffff;
          }

          #battery, #clock, #custom-hostname, #custom-ip, #tray {
            padding: 0 8px;
          }

          #battery          { color: #6DFF00; }
          #battery.warning  { color: #FFB923; }
          #battery.critical { color: #FF0027; }
          #battery.charging { color: #00AFE3; }
          #clock.time       { color: #00C085; }
          #clock.date       { color: #BC5A90; }
          #custom-hostname  { color: #FA8C1F; }
          #custom-ip        { color: #2381CA; }
        '';
      };

      wayland.windowManager.sway.config.bars = [
        {
          id = "bar-0";
          command = "${pkgs.waybar}/bin/waybar";
          mode = "hide";
          hiddenState = "hide";
          position = "bottom";
          statusCommand = null;
          trayOutput = null;
        }
      ];
    }
  ];
}

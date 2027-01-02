{ lib, pkgs, ... }:

{
  imports =
    [
      ./appearance.nix
      ./idle.nix
      ./keybindings.nix
      ./waybar.nix
      ./workspaces.nix
    ];

  options.my.sway.primaryOutput = lib.mkOption {
    type = lib.types.nullOr lib.types.str;
    default = null;
    description = ''
      Output that gets the full status bar and tray. Other outputs only show
      workspaces and the hostname. If null, every output gets the full bar.
    '';
  };

  config = {
    programs.sway = {
      enable = true;
      wrapperFeatures.gtk = true;
    };

    # used by waybar and the window titles
    fonts.packages = [ pkgs.nerd-fonts.hack ];

    # Run Electron and Chromium apps natively on Wayland (sharp on scaled outputs)
    environment.sessionVariables.NIXOS_OZONE_WL = "1";

    environment.systemPackages = with pkgs; [
      grim          # screenshot
      slurp         # region select
      wl-clipboard  # wl-copy and wl-paste
      wtype         # lets rofimoji type
    ];

    home-manager.sharedModules = [
      {
        # auto-reload sway when we rebuild the nixos config
        xdg.configFile."sway/config".onChange = ''
          for sock in /run/user/$(id -u)/sway-ipc.*.sock; do
            [ -S "$sock" ] && ${pkgs.sway}/bin/swaymsg -s "$sock" reload || true
          done
        '';

        wayland.windowManager.sway = {
          enable = true;
          package = null; # installed by programs.sway above
          config = {
            modifier = "Mod4";
            terminal = "alacritty";

            focus = {
              followMouse = false;
              mouseWarping = false;
              wrapping = "yes";
            };
            workspaceAutoBackAndForth = false;

            seat."*" = {
              # hide mouse cursor after x milliseconds
              hide_cursor = "3000";
            };

            window.commands = [
              # force border on windows that override them
              { criteria = { all = true; }; command = "border pixel 3"; }
            ];

            # app_id matches native Wayland windows, class matches XWayland
            floating.criteria = [
              { app_id = "zoom"; title = "zoom"; }
              { class = "zoom"; title = "zoom"; }
              { title = "ss-keymap-overlay"; }
            ];
          };
        };
      }
    ];
  };
}

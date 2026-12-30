# Peripherals move between machines, so their settings live here and not in a
# host config. `sudo keyd monitor` lists device IDs and button names.
{ pkgs, ... }:

{
  environment.systemPackages = [ pkgs.keyd ];

  services.keyd = {
    enable = true;

    keyboards.default = {
      ids = [
        "*"
        # keyd counts anything with volume or media keys as a keyboard, including
        # some mice. Exclude a mouse here if it starts scrolling backwards.
        "-a8f8:1829" # QMK keyboard (Scylla Splinky)
        "-9512:9512" # Unified Remote's virtual input device
        "-046d:407b" # Logitech MX Vertical
      ];
      settings = {
        main = {
          # Ctrl on Caps Lock
          capslock = "layer(control)";

          # swap Alt and Win
          leftalt = "layer(meta)";
          leftmeta = "layer(alt)";

          leftshift = "layer(shift)";
          rightshift = "layer(shift)";
        };

        # both Shifts together for Caps Lock
        shift = {
          leftshift = "capslock";
          rightshift = "capslock";
        };
      };
    };

    # Kensington SlimBlade Pro: top-right is middle click, top-left is back
    keyboards.trackball = {
      ids = [ "m:047d:80d7" ];
      settings.main = {
        mouse1 = "middlemouse"; # top-right
        middlemouse = "mouse1"; # top-left
      };
    };
  };

  # keep disable-while-typing working on laptops, now that keys come through keyd
  environment.etc."libinput/local-overrides.quirks".text = ''
    [keyd virtual keyboard]
    MatchUdevType=keyboard
    MatchName=keyd virtual keyboard
    AttrKeyboardIntegration=internal
  '';

  home-manager.sharedModules = [
    {

      # mouse pointer speed/acceleration
      wayland.windowManager.sway.config.input."type:pointer" = {
        accel_profile = "adaptive";
        pointer_accel = "-1";
      };

      # Reverse scrolling for the trackball only. keyd passes it through this
      # virtual device, and it is the only mouse keyd is told to manage.
      wayland.windowManager.sway.config.input."4012:6878:keyd_virtual_pointer" = {
        natural_scroll = "enabled";
      };
    }
  ];
}

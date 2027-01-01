{ config, pkgs, ... }:

# Motu CueMix is not included (binary too big to commit.) Place the dir at `/home/usr/.config/motu/com.motu.CueMix5-1.0.0`. A desktop entry is included, so if electron is installed and the app is in the right spot, it should work.

let
  cuemix = pkgs.makeDesktopItem {
    name = "cuemix5";
    desktopName = "Motu CueMix 5";
    exec = "electron ${config.users.users.${config.my.user.name}.home}/.config/motu/com.motu.CueMix5-1.0.0/resources/app.asar";
  };
in
{
  environment.systemPackages = with pkgs; [
    electron
  ];

  home-manager.sharedModules = [
    {
      home.packages = [ cuemix ];
    }
  ];

}

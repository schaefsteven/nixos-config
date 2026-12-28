{ config, ... }:

{
  networking.networkmanager.enable = true;

  users.users.${config.my.user.name}.extraGroups = [ "networkmanager" ];
}

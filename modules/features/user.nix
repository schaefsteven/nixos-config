{ lib, config, ... }:

let 
  name = config.my.user.name;
in
{
  options.my.user.name = lib.mkOption {
    type = lib.types.str;
    default = "usr";
    description = "Login name of the primary user.";
  };
   
  config = {
    users.users.${name} = {
      isNormalUser = true;
      uid = 1000;
      description = "Primary user";
      extraGroups = [ "wheel" ];
    };

  };
}

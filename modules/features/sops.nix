{ config, inputs, ... }:

{
  imports =
    [
      inputs.sops-nix.nixosModules.sops
    ];

  sops = {
    defaultSopsFile = ../../secrets/secrets.yaml;
    defaultSopsFormat = "yaml";
    age.keyFile = "${config.users.users.${config.my.user.name}.home}/.config/sops/age/keys.txt";
  };
}

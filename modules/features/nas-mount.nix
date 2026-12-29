{ config, pkgs, ... }:


let 
  name = config.my.user.name;
in
{
  sops.secrets."smb_credentials" = {};

  environment.systemPackages = with pkgs; [
    cifs-utils
  ];

  imports =
    [
      ./sops.nix
    ];

  # NAS mount
  fileSystems."/mnt/n" = {
    device = "//192.168.1.2/steven";
    fsType = "cifs";
    options = [
      "x-systemd.automount"
      "noauto"
      "x-systemd.idle-timeout=60"
      "x-systemd.device-timeout=5s"
      "x-systemd.mount-timeout=5s"
      "cred=${config.sops.secrets.smb_credentials.path}"
      "uid=${toString config.users.users.${name}.uid}"
      "gid=${toString config.users.groups.users.gid}"
    ];
  };

  fileSystems."/mnt/shared" = {
    device = "//192.168.1.2/shared";
    fsType = "cifs";
    options = [
      "x-systemd.automount"
      "noauto"
      "x-systemd.idle-timeout=60"
      "x-systemd.device-timeout=5s"
      "x-systemd.mount-timeout=5s"
      "cred=${config.sops.secrets.smb_credentials.path}"
      "uid=${toString config.users.users.${name}.uid}"
      "gid=${toString config.users.groups.users.gid}"
    ];
  };

}

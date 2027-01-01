{ config, ... }:

{
  # game drive
  boot.supportedFilesystems = ["ntfs"];
  fileSystems."/mnt/g" = {
    device = "/dev/disk/by-uuid/6692F0CE92F0A3A9";
    fsType = "ntfs";
    options = [
      "nofail"
      "uid=${toString config.users.users.usr.uid}"
      "gid=${toString config.users.groups.users.gid}"
    ];
  };
}

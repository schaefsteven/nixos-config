{ ... }:

{
  boot.loader = {
    efi.canTouchEfiVariables = false;
    timeout = 20;
    grub = {
      # To re-generate Windows grub entry, disable the extraEntries and enable 
      # useOSProber, then copy the windows menu entry from /boot/grub/grub.cfg 
      # into extraEntries.
      enable = true;
      useOSProber = false;
      extraEntries = ''
        menuentry 'Windows Boot Manager (on /dev/nvme0n1p1)' --class windows --class os $menuentry_id_option 'osprober-efi-AC63-F291' {
          insmod part_gpt
          insmod fat
          search --no-floppy --fs-uuid --set=root AC63-F291
          chainloader /EFI/Microsoft/Boot/bootmgfw.efi
        }
        '';
      efiInstallAsRemovable = true;
      efiSupport = true;
      device = "nodev";
      gfxmodeEfi = "2560x1440";
      fontSize = 48;
      timeoutStyle = "menu";
    };
  };
}

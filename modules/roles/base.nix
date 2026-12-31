{ pkgs, ... }: 

{
  imports = 
    [
      ../features/git.nix
      ../features/home-manager.nix
      ../features/locale.nix
      ../features/nix.nix
      ../features/user.nix
      ../features/zsh.nix
      ../features/sudo.nix
      ../features/neovim.nix
      ../features/networking.nix
      ../features/bashmount.nix
      ../features/udisks2.nix
      ../features/flatpak.nix
      ../features/input-devices.nix
    ];

  environment.systemPackages = with pkgs; [
    cifs-utils # for mounting NAS, etc
    cowsay
    dig
    fastfetch
    inxi
    jq
    lolcat
    nmap
    pciutils
    playerctl
    python3
    python314Packages.pip
    ranger
    sops
    tldr
    tree
    unzip
    usbutils # lsusb
  ];
}

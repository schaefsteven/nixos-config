{ pkgs, ... }:

# TODO: split this up into "DE" and "workstation"

{
  imports = 
    [
      ../features/obs.nix
      ../features/printing.nix
      ../features/nas-mount.nix
      ../features/alacritty.nix
      ../features/btop.nix
      ../features/firefox.nix
      ../features/gh-cli.nix
      ../features/tmux.nix
      ../features/rofi.nix
      ../features/classic-games.nix
    ];

  environment.systemPackages = with pkgs; [

    # terminal apps
    ffmpeg
    pandoc
    texliveTeTeX
    xclip
    xdotool

    # desktop apps
    discord
    gimp
    google-chrome
    libreoffice
    obsidian
    orca-slicer
    pkgsRocm.blender
    reaper
    spotify
    ungoogled-chromium
    vlc
    xfce.thunar
    zoom-us

    # desktop utilities
    feh
    gpick
    ksnip
    pavucontrol
    qdirstat

  ];

}

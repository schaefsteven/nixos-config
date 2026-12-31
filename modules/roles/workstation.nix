{ pkgs, ... }:

# TODO: split this up into "DE" and "workstation"

{
  imports = 
    [
      ../features/alacritty.nix
      ../features/btop.nix
      ../features/classic-games.nix
      ../features/dunst.nix
      ../features/firefox.nix
      ../features/fonts.nix
      ../features/gh-cli.nix
      ../features/nas-mount.nix
      ../features/obs.nix
      ../features/printing.nix
      ../features/rofi.nix
      ../features/sound.nix
      ../features/ssh.nix
      ../features/stylix.nix
      ../features/thunar.nix
      ../features/tmux.nix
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
    zoom-us

    # desktop utilities
    feh
    gpick
    ksnip
    pavucontrol
    qdirstat

  ];

}

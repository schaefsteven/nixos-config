{ pkgs, ... }:

{
  programs.neovim = {
    enable = true;
    defaultEditor = true;
  };

  environment = {
    systemPackages = with pkgs; [
      gcc
      ripgrep
    ];

    variables = {
      VISUAL = "nvim";
    };
  };
}

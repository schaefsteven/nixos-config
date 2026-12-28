{ ... }:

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
      # ../features/cli-tools.nix
    ];
}

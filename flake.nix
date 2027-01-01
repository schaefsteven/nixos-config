{
  description = "Nixos config flake";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
    nixpkgs-big-launcher.url = "github:nixos/nixpkgs?ref=nixos-24.05";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    stylix = {
      url = "github:nix-community/stylix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    sops-nix = {
      url = "github:Mic92/sops-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, nixpkgs, nixpkgs-big-launcher, ... } @inputs:
  let
    system = "x86_64-linux";
    pkgs = nixpkgs.legacyPackages.${system};
    pkgs-big-launcher = nixpkgs-big-launcher.legacyPackages.${system};
  in
  # hostnames pool: https://en.wikipedia.org/wiki/List_of_proper_names_of_exoplanets
  {
    packages.${system} = {
      big-launcher = pkgs-big-launcher.callPackage ./derivations/big-launcher/big-launcher.nix {};
    };
    nixosConfigurations =
      let
        mkHost = hostConfig: nixpkgs.lib.nixosSystem {
          specialArgs = { inherit inputs self; };
          modules = [
            hostConfig
            inputs.home-manager.nixosModules.default
            inputs.stylix.nixosModules.stylix
          ];
        };
      in
      {
        arion = mkHost ./hosts/arion/configuration.nix;
        brahe = mkHost ./hosts/brahe/configuration.nix;
        naron = mkHost ./hosts/naron/configuration.nix;
      };
  };
}

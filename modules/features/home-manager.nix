{ inputs, ... }:

{
  home-manager = {
    useGlobalPkgs = true; # allow unfree packages to be installed by home-manager
    extraSpecialArgs = { inherit inputs; };
    backupFileExtension = "backup";
  };
}

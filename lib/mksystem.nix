# This function creates a NixOS system based on config.
{ nixpkgs, overlays, inputs }:

name:
{
  system,
  user
}:

let
  # The config files for this system.
  machineConfig = ../machines/${name}.nix;
  userHMConfig = ../users/${user}/home-manager.nix;
  diskoConfig = ../modules/disko-config.nix;

in nixpkgs.lib.nixosSystem {
  inherit system;

  modules = [
    # Apply overlays.
    { nixpkgs.overlays = overlays; }

    # Allow unfree packages.
    { nixpkgs.config.allowUnfree = true; }

    inputs.disko.nixosModules.disko
    diskoConfig

    machineConfig
    inputs.home-manager.nixosModules.home-manager {
      home-manager.useGlobalPkgs = true;
      home-manager.useUserPackages = true;
      home-manager.backupFileExtension = "backup";
      home-manager.extraSpecialArgs = { inherit inputs; };
 
      home-manager.users.${user} = import userHMConfig {
        inputs = inputs;
        currentSystemName = name;
      };
      # home-manager.users.agent = import ../users/weak-user/home-manager.nix {
      #   inherit inputs;
      #   currentSystemName = name;
      # };
    }
 
    {
      config._module.args = {
        currentSystem = system;
        currentSystemName = name;
        currentSystemUser = user;
        inputs = inputs;
      };
    }
  ];
}

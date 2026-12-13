{
  description = "A simple NixOS flake";

  inputs = {
    # NixOS official package source, using the nixos-26.05 branch here
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    caelestia-shell = {
      url = "github:caelestia-dots/shell";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, nixpkgs, home-manager, caelestia-shell, ... }@inputs: {
    # Please replace my-nixos with your hostname
    nixosConfigurations.oleksandr = nixpkgs.lib.nixosSystem {
      modules = [
        ./configuration.nix
        ./wm.nix
        home-manager.nixosModules.home-manager
        {
          home-manager.useGlobalPkgs = true;
          home-manager.useUserPackages = true;
          home-manager.users.oleks = {
            imports = [
              caelestia-shell.homeManagerModules.default
              ./home.nix
            ];
          };
        }
      ];
    };
  };
}

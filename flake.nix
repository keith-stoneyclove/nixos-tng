{
  description = "My flake for my computers";

  inputs = {
    nixpkgs.url = "github:Nixos/nixpkgs/nixos-26.05";
    flake-parts.url = "github:hercules-ci/flake-parts";
    nixos-hardware.url = "github:NixOS/nixos-hardware/master";
    agenix.url = "github:ryantm/agenix";
    home-manager = {
      url = "github:nix-community/home-manager/release-26.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    disko = {
      url = "github:nix-community/disko";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    #nixvim.url = "github:nix-community/nixvim";
    nvf = {
      url = "github:notashelf/nvf";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    impermanence = {
      url = "github:nix-community/impermanence";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    plasma-manager = {
      url = "github:nix-community/plasma-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, nixpkgs, nixos-hardware, agenix, home-manager, disko, nvf, impermanence, plasma-manager, ... } @inputs: {

    nixosConfigurations.nixos-vm = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      specialArgs = { inherit inputs; };
      modules = [
        ./hosts/nixos-vm/configuration.nix
        nvf.nixosModules.default
        agenix.nixosModules.default
        ./apps/vim
        ./apps/flakes
        ./apps/tailscale
      ];
    };
    nixosConfigurations.skookum2 = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      specialArgs = { inherit inputs; };
      modules = [
        ./hosts/skookum2/configuration.nix
        nvf.nixosModules.default
        agenix.nixosModules.default
        home-manager.nixosModules.home-manager
        {
          home-manager.useGlobalPkgs = true;
          home-manager.useUserPackages = true;
          home-manager.users.keith = import ./modules/home-manager/keith;
        }
        ./apps/vim
        ./apps/flakes
        ./apps/tailscale
        ./modules/desktop_env/kde
        ./modules/scanner.nix
        ./modules/printer.nix
#        ./modules/home-manager
      ];
    };
  };
}

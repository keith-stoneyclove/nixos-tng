{
  description = "My flake for my computers";

  inputs = {
    # --- Core Infrastructure ---
    nixpkgs.url = "github:Nixos/nixpkgs/nixos-26.05";
    flake-parts.url = "github:hercules-ci/flake-parts";

    # --- Flatpak ----------------
    nix-flatpak.url = "github:gmodena/nix-flatpak/?ref=latest";

    # --- System & Provisioning ---
    nixos-hardware.url = "github:NixOS/nixos-hardware/master";

    disko.url = "github:nix-community/disko";
    disko.inputs.nixpkgs.follows = "nixpkgs";

    # --- State, Storage & Secrets ---
    impermanence.url = "github:nix-community/impermanence";
    impermanence.inputs.nixpkgs.follows = "nixpkgs";

    sops-nix.url = "github:Mic92/sops-nix";
    sops-nix.inputs.nixpkgs.follows = "nixpkgs";

    git-hooks.url = "github:cachix/git-hooks.nix";
    git-hooks.inputs.nixpkgs.follows = "nixpkgs";

    # --- User Profile & Environment ---
    home-manager.url = "github:nix-community/home-manager/release-26.05";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";

    plasma-manager.url = "github:nix-community/plasma-manager";
    plasma-manager.inputs.nixpkgs.follows = "nixpkgs";

    x-plymouth.url = "github:x-tech-laboratories/X-Plymouth";

    # --- Editor / Applications ---
    nvf.url = "github:notashelf/nvf";
    nvf.inputs.nixpkgs.follows = "nixpkgs";

    # My repositories
    my-secrets = {
      url = "git+ssh://git@github.com/keith-stoneyclove/nixos-tng-secrets.git";
      flake = true;
    };
  };

  outputs =
    {
      self,
      nixpkgs,
      nix-flatpak,
      nixos-hardware,
      agenix,
      sops-nix,
      home-manager,
      disko,
      nvf,
      impermanence,
      plasma-manager,
      x-plymouth,
      my-secrets,
      git-hooks,
      ...
    }@inputs:
    let
      supportedSystems = [
        "x86_64-linux"
        "aarch64-linux"
      ];
      forAllSystems = nixpkgs.lib.genAttrs supportedSystems;
    in
    {

      # === VM & Test environments ========

      # --- Nix-vm

      nixosConfigurations.nix-vm = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        specialArgs = { inherit inputs; };
        modules = [
          ./hosts/nixos-vm/configuration.nix
          nvf.nixosModules.default
          agenix.nixosModules.default
          ./apps/vim
          ./apps/flakes-enable
          ./apps/tailscale
        ];
      };
      # === Laptops ==============

      # --- skookum2 -------------

      nixosConfigurations.skookum2 = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        specialArgs = { inherit inputs; };
        modules = [
          ./hosts/skookum2/configuration.nix
          nix-flatpak.nixosModules.nix-flatpak
          nvf.nixosModules.default
          x-plymouth.nixosModules.default
          agenix.nixosModules.default
          {
            environment.systemPackages = [ agenix.packages.x86_64-linux.default ];
          }
          sops-nix.nixosModules.sops
          ./modules/users/keith
          home-manager.nixosModules.home-manager
          {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
            home-manager.users.keith = import ./modules/users/keith/home-manager;
          }
          ./apps/vim
          ./apps/ssh
          ./apps/git
          ./apps/flakes-enable
          ./apps/tailscale
          ./apps/syncing
          ./apps/gaming
          ./apps/libreoffice
          ./apps/flatpak
          ./apps/flatpak/flatseal.nix
          ./apps/flatpak/musa_cad.nix
          ./apps/flatpak/yubico_authenicator.nix
          ./apps/security
          ./apps/zip
          ./apps/tree
          ./apps/zip
          ./apps/cad
          ./modules/desktop_env/kde
          ./modules/scanner.nix
          ./modules/printer.nix
          #./modules/virtualbox
          ./modules/virt-manager
          #./modules/home-manager
        ];
      };

      # --- hollowknight ---------
      nixosConfigurations.hollowknight = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        specialArgs = { inherit inputs; };
        modules = [
          ./hosts/hollowknight/configuration.nix
          nix-flatpak.nixosModules.nix-flatpak
          nvf.nixosModules.default
          x-plymouth.nixosModules.default
          agenix.nixosModules.default
          {
            environment.systemPackages = [ agenix.packages.x86_64-linux.default ];
          }
          sops-nix.nixosModules.sops
          ./modules/users/keith
          ./modules/users/liz
          ./apps/vim
          ./apps/ssh
          ./apps/flakes-enable
          ./apps/tailscale
          ./apps/libreoffice
          ./apps/flatpak
          ./apps/flatpak/flatseal.nix
          ./modules/desktop_env/kde
          ./modules/scanner.nix
          ./modules/printer.nix
        ];
      };

      ## === Servers =============

      # --- Oreo -----------------

      nixosConfigurations.oreo = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        specialArgs = { inherit inputs; };
        modules = [
          ./hosts/oreo/configuration.nix
          #nvf.nixosModules.default
          agenix.nixosModules.default
          {
            environment.systemPackages = [ agenix.packages.x86_64-linux.default ];
          }
          sops-nix.nixosModules.sops
          ./modules/users/keith
          home-manager.nixosModules.home-manager
          {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
            home-manager.users.keith = import ./modules/users/keith/home-manager;
          }
          ./apps/vim
          ./apps/ssh
          ./apps/flakes-enable
          ./apps/tailscale
          ./apps/security
        ];
      };

      # 2. Pre-commit checks (runs gitleaks on every commit)
      checks = forAllSystems (system: {
        pre-commit-check = git-hooks.lib.${system}.run {
          src = ./.;
          hooks = {
            gitleaks.enable = true;
            # Optional: uncomment to auto-format .nix files before committing
            # nixfmt.enable = true;
          };
        };
      });

      # 3. DevShell that installs the Git hook automatically
      devShells = forAllSystems (
        system:
        let
          pkgs = nixpkgs.legacyPackages.${system};
          preCommit = self.checks.${system}.pre-commit-check;
        in
        {
          default = pkgs.mkShell {
            inherit (preCommit) shellHook;
            buildInputs = preCommit.enabledPackages;
          };
        }
      );
    };
}

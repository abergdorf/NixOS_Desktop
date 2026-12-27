# flake.nix
{
  description = "NixOS configuration";
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    home-manager.url = "github:nix-community/home-manager";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";
    hyprland.url = "github:hyprwm/Hyprland";
    sops-nix.url = "github:Mic92/sops-nix";
    sops-nix.inputs.nixpkgs.follows = "nixpkgs";
    pia.url = "github:Fuwn/pia.nix";
    pia.inputs.nixpkgs.follows = "nixpkgs";
    zen-browser = {
      url = "github:0xc000022070/zen-browser-flake";
      inputs = {
        # IMPORTANT: To ensure compatibility with the latest Firefox version, use nixpkgs-unstable.
        nixpkgs.follows = "nixpkgs";
        home-manager.follows = "home-manager";
      };
    };
    noctalia.url = "github:noctalia-dev/noctalia";
    noctalia.inputs.nixpkgs.follows = "nixpkgs"; # this line is optional, prevents downloading two versions of nixpkgs but disables cache
   # artcraft.url = "path:/home/nixandrew/Applications/Storycraft";
   # artcraft.inputs.nixpkgs.follows = "nixpkgs";
  };

  outputs = inputs@{ nixpkgs, home-manager, sops-nix, pia, noctalia, zen-browser, ... }:
  let
    pkgs = import nixpkgs {
      system = "x86_64-linux";
      config = {
        allowUnfree = true;
        allowUnfreePredicate = (pkg: true);
        permittedInsecurePackages = [
          "olm-3.2.16"
        ];
      };
     # overlays = [
     #   artcraft.overlays.default
     # ];
    };
  in
  {
    nixosConfigurations = {
      default = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        specialArgs = {inherit inputs; };
        modules = [
          ./configuration.nix
          home-manager.nixosModules.home-manager
          {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
            home-manager.users.andrew = ./home.nix;
          }
          sops-nix.nixosModules.sops
          pia.nixosModules."x86_64-linux".default
          {nixpkgs.pkgs = pkgs;}

          # This overlay is what provides the pkgs argument to configuration.nix
          ({
            nixpkgs.overlays = [
              (import ./overlays/plex.nix)
            ];
          })
        ];
      };
      white_mamba = nixpkgs.lib.nixosSystem {
	      system = "x86_64-linux";
	      specialArgs = {inherit inputs; };
	      modules = [
	        ./hosts/white_mamba/configuration.nix
	        ./hosts/white_mamba/hardware-configuration.nix
          home-manager.nixosModules.home-manager
          {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
            home-manager.users.nixandrew = ./hosts/white_mamba/home.nix;
          }
         # ({
         #   nixpkgs.overlays = [
         #     artcraft.overlays.default
         #   ];
         # })
         # ({
         #   nixpkgs.overlays = [
         #     artcraft.overlays.default
         #     (final: prev: {
         #       semgrep-core = prev.semgrep-core.overrideAttrs (old: {
         #         fixupPhase = builtins.replaceStrings
         #           [ "patchelf --set-interpreter" ]
         #           [ "patchelf --page-size 4096 --set-interpreter" ]
         #           (old.fixupPhase or "");
         #       });

         #       semgrep = prev.semgrep.overridePythonAttrs (old: {
         #         # Remove pyjwt from runtime dependency checking, or ignore the check
         #         pythonRelaxDeps = (old.pythonRelaxDeps or [ ]) ++ [ "pyjwt" ];
         #       });
         #     })
         #   ];
         # })
	      ];
      };
    };
  };
}

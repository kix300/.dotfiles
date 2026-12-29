{
  description = "Kix's Flake";

  inputs = {
    kixvim.url = "github:kix300/KixVim";
    nixos-hardware.url = "github:NixOS/nixos-hardware/master";
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    stylix.url = "github:danth/stylix";
    noctalia = {
      url = "github:noctalia-dev/noctalia-shell";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nix-index-database = {
      url = "github:nix-community/nix-index-database";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    zen-browser.url = "github:0xc000022070/zen-browser-flake";
  };

  outputs =
    {
      self,
      nixpkgs,
      nixos-hardware,
      home-manager,
      nix-index-database,
      stylix,
      kixvim,
      ...
    }@inputs:
    let
      mkHost =
        {
          hostPath,
          user,
          homePath,
          system ? "x86_64-linux",
          extraModules ? [ ],
          withKixvim ? true,
          useGlobalPkgs ? false,
        }:
        nixpkgs.lib.nixosSystem {
          specialArgs = {
            inherit inputs system;
            inherit (self) outputs;
          };
          modules = [
            hostPath
            nix-index-database.nixosModules.nix-index
            home-manager.nixosModules.home-manager
            {
              home-manager = {
                inherit useGlobalPkgs;
                useUserPackages = true;
                backupFileExtension = ".bak";
                extraSpecialArgs = { inherit inputs; };
                sharedModules = [ stylix.homeModules.stylix ];
                users.${user} = import homePath;
              };
            }
          ]
          ++ nixpkgs.lib.optional withKixvim kixvim.nixosModules.default
          ++ extraModules;
        };
    in
    {
      nixosConfigurations = {
        laptop = mkHost {
          hostPath = ./hosts/ozen;
          user = "ozen";
          homePath = ./home/ozen/home.nix;
          useGlobalPkgs = true;
          extraModules = with nixos-hardware.nixosModules; [
            asus-zephyrus-ga401
            asus-battery
          ];
        };

        home = mkHost {
          hostPath = ./hosts/ozen_home;
          user = "ozen";
          homePath = ./home/ozen_home/home.nix;
        };

        ozen_work = mkHost {
          hostPath = ./hosts/ozen_work;
          user = "ozen_work";
          homePath = ./home/ozen_work/home.nix;
        };

        kiki = mkHost {
          hostPath = ./hosts/kiki_vm;
          user = "kiki";
          homePath = ./home/kiki_vm/home.nix;
          withKixvim = false;
        };

        meptik = mkHost {
          hostPath = ./hosts/meptik;
          user = "meptik";
          homePath = ./home/meptik/home.nix;
          useGlobalPkgs = true;
          extraModules = [ nixos-hardware.nixosModules.asus-fx506hm ];
        };
      };
    };
}

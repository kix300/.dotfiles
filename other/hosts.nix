{ inputs, self, ... }:
let
  inherit (inputs)
    nixpkgs
    nix-index-database
    kixvim
    ;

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
        self.nixosModules.home-manager
        {
          home-manager = {
            inherit useGlobalPkgs;
            users.${user} = import homePath;
          };
        }
      ]
      ++ nixpkgs.lib.optional withKixvim kixvim.nixosModules.default
      ++ extraModules;
    };
in
{
  flake = {
    nixosConfigurations = {
      home = mkHost {
        hostPath = ../hosts/ozen_home;
        user = "ozen";
        homePath = ../home/ozen_home/home.nix;
      };

      ozen_work = mkHost {
        hostPath = ../hosts/ozen_work;
        user = "ozen_work";
        homePath = ../home/ozen_work/home.nix;
      };

      kiki = mkHost {
        hostPath = ../hosts/kiki_vm;
        user = "kiki";
        homePath = ../home/kiki_vm/home.nix;
        withKixvim = false;
      };
    };
  };
}

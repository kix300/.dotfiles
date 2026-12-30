{ inputs, self, ... }:
{
  flake.nixosModules = {
    base.imports = [
      self.nixosModules.home-manager
      inputs.nix-index-database.nixosModules.nix-index
    ];

    #exemple pour faire 2 separation
    default.imports =
      (with self.nixosModules; [
        base
        core
      ])
      ++ [
        inputs.kixvim.nixosModules.default
      ];
  };
}

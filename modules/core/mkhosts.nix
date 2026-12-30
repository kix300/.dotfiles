{ inputs, self, ... }:
{
  flake.lib.mkHost =
    modules:
    inputs.nixpkgs.lib.nixosSystem {
      specialArgs = {
        inherit inputs;
        inherit (self) outputs;
        system = "x86_64-linux";
      };
      modules = [ self.nixosModules.default ] ++ modules;
    };
}

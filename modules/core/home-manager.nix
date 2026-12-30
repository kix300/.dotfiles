{ inputs, ... }:
{
  flake.nixosModules.home-manager = {
    imports = [ inputs.home-manager.nixosModules.home-manager ];

    home-manager = {
      useUserPackages = true;
      backupFileExtension = "bak";
      extraSpecialArgs = { inherit inputs; };
      sharedModules = [ ];
    };
  };
}

{ self, ... }:
{
  flake.nixosConfigurations.home = self.lib.mkHost (
    #nixos modules
    (with self.nixosModules; [
      hyprland
      prepkgs
      steam
    ])
    ++ [
      # self.modules.nixos.hyprland
      ./_nixos
      {
        # home manager modules
        home-manager.users.ozen.imports = with self.modules.homeManager; [
          base
          hyprland
        ];
      }
    ]
  );
}

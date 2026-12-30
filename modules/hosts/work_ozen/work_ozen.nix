{ self, ... }:
{
  flake.nixosConfigurations.work = self.lib.mkHost (
    #nixos modules
    (with self.nixosModules; [
      niri
      prepkgs
      virtualbox
      k3s
    ])
    ++ [
      # self.modules.nixos.hyprland
      ./_nixos
      {
        # home manager modules
        home-manager.users.ozen_work.imports = with self.modules.homeManager; [
          base
          niri
        ];
      }
    ]
  );
}

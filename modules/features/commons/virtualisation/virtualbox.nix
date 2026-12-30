{ _, ... }:
{
  flake.nixosModules.virtualbox = {
    users.extraGroups.vboxusers.members = [
      "ozen"
      "ozen_work"
      "ozen_home"
    ];
    nixpkgs.config.allowUnfree = true;
    virtualisation.virtualbox = {
      host = {
        enable = true;
        enableExtensionPack = true;
      };
      guest = {
        enable = false;
        dragAndDrop = false;
      };
    };
  };
}

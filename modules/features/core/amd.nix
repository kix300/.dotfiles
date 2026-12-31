{ _, ... }:
{
  flake.nixosModules.amd = {
    services.lact.enable = true;
  };
}

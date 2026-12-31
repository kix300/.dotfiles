{ _, ... }:
{
  flake.nixosModules.amd = {
    services.lact.enable = true;
    hardware.amdgpu.overdrive.enable = true;
  };
}

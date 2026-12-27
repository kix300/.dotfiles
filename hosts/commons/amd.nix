{ _, ... }:
{
  services.lact.enable = true;
  # this add ppfeature
  hardware.amdgpu.overdrive.enable = true;
}

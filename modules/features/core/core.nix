# { ... }:
#
# {
#   imports = [
#     ./virtualisation/libvirt.nix
#     ./virtualisation/docker.nix
#   ];
# }
{ self, ... }:
{
  flake.nixosModules.core.imports = with self.nixosModules; [
    services
    programs
    # prepkgs
    packages
    other
    hardware
    libvirt
    docker
    amd
  ];
}

{ ... }:

{
  imports = [
    ./packages.nix
    ./programs.nix
    ./services.nix
    ./hardware.nix
    ./other.nix
    ./virtualisation/libvirt.nix
    ./virtualisation/docker.nix
  ];
}

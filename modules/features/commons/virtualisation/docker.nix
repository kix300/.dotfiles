# docker.nix cannot be in same time as podman.nix
{ _, ... }:
{
  flake.nixosModules.docker = {
    virtualisation = {
      docker = {
        enable = true;
      };
    };
  };
}

{ _, ... }:
{
  flake.nixosModules.msi = { config, ... }: {
    systemd.services.nvidia-power-limit = {
      description = "Set NVIDIA GPU power limit";
      wantedBy = [ "multi-user.target" ];
      after = [ "systemd-modules-load.service" ];
      serviceConfig = {
        Type = "oneshot";
        RemainAfterExit = true;
        ExecStart = "${config.hardware.nvidia.package.bin}/bin/nvidia-smi -pl 160";
      };
    };

    services.xserver.videoDrivers = [
      "nvidia"
      "nvidia_drm"
      "nvidia_modeset"
    ];
    hardware = {

      nvidia.package = config.boot.kernelPackages.nvidiaPackages.legacy_580;
      enableRedistributableFirmware = true;
      graphics.enable = true;
      nvidia.open = false;
    };
  };
}

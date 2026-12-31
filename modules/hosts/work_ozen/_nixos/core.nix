{ _, ... }:
{

  environment.sessionVariables.NIXOS_OZONE_WL = "1";

  networking = {
    hostName = "laptop_work";
    hosts = {
      "192.168.1.52" = [ "forgejo.kix.lab" ];
      "127.0.0.1" = [ "grafana.lgtm.local" ]; # lgtm
    };
  };

  boot = {
    loader = {
      systemd-boot.enable = true;
      efi.canTouchEfiVariables = true;
    };
    # remove this broken packages i guess ive added it for some wifi problem that come from my box
    # extraModulePackages = with config.boot.kernelPackages; [ rtl8812au ];
    kernelModules = [
      "8812au"
      "amdgpu.dc=1"
      "iwlwifi"
      "iwlmvm"
      "amdgpu"
      "ucsi_ccg"
    ];
    kernelParams = [
      "iwlwifi.11ax_disable=0" # Active le Wi-Fi 6 (802.11ax)
      "iwlwifi.power_save=0" # Désactive l'économie d'énergie (peut améliorer les perfs)
    ];
  };
  hardware.enableRedistributableFirmware = true;
}

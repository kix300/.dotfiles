{
  lib,
  ...
}:
{

  fileSystems."/mnt/bob" = {
    device = "/dev/disk/by-uuid/0947a22a-329d-432a-9db6-c71138e5d872";
    fsType = "ext4";
    options = [
      "users"
      "rw"
      "exec"
      "relatime"
    ];
  };

  networking = {
    hostName = "ozen_home";
  };

  #env variable for guitar plugin
  environment.variables = {
    LV2_PATH = [
      "$HOME/.lv2"
      "$HOME/.nix-profile/lib/lv2"
      "/etc/profiles/per-user/ozen/lib/lv2"
      "/run/current-system/sw/lib/lv2"
    ];
  };

  systemd = {
    sleep.settings.Sleep = {
      AllowSuspend = "no";
      AllowHibernation = "no";
      AllowSuspendThenHibernate = "no";
      AllowHybridSleep = "no";
    };

  };
  boot = {
    loader = {
      grub = {
        enable = true;
        device = "/dev/sda";
      };
      systemd-boot.enable = lib.mkForce false;
      efi.canTouchEfiVariables = lib.mkForce false;
    };
    kernelModules = [
      "rtl88x2bu"
      "ucsi_ccg"
    ];
    kernelParams = [
      "iwlwifi.11ax_disable=0" # Active le Wi-Fi 6 (802.11ax)
      "iwlwifi.power_save=0" # Désactive l'économie d'énergie (peut améliorer les perfs)
      #should fix crash nvidia msi 1070
      #should not needed now cause switched on amd
      # "pcie_aspm=off"
      # "pcie_port_pm=off"

    ];
  };
}

{
  pkgs,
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
    # Dns on home lab
    # hosts = {
    #   "192.168.1.52" = [ "forgejo.kix.lab" ];
    # };
    networkmanager.enable = true;
    wireless.iwd = {
      enable = false;
      settings = {
        General = {
          EnableNetworkConfiguration = true;
        };
        IPv6 = {
          Enabled = true;
        };
        Settings = {
          AutoConnect = true;
        };
      };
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
  boot = {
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
  xdg.portal = {
    enable = true;
    extraPortals = [
      pkgs.xdg-desktop-portal-hyprland
      pkgs.xdg-desktop-portal-gtk
    ];
    configPackages = [ pkgs.xdg-desktop-portal-hyprland ];
    config = {
      common = {
        default = [ "gtk" ];
      };
      hyprland = {
        default = [
          "hyprland"
          "gtk"
        ];
        "org.freedesktop.impl.portal.Screenshot" = [ "hyprland" ];
        "org.freedesktop.impl.portal.ScreenCast" = [ "hyprland" ];
      };
    };
  };
}

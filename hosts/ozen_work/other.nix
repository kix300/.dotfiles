{ pkgs, lib, ... }:
{

  environment.sessionVariables.NIXOS_OZONE_WL = "1";

  xdg.portal = {
    enable = true;
    extraPortals = [
      pkgs.xdg-desktop-portal-gtk
    ];
    config = {
      common = {
        default = [ "gtk" ];
      };
      niri = lib.mkForce {
        default = [ "gtk" ];
        "org.freedesktop.impl.portal.Settings" = "gtk";
        "org.freedesktop.impl.portal.FileChooser" = "gtk";
        "org.freedesktop.impl.portal.ScreenCast" = "gnome";
        "org.freedesktop.impl.portal.Screenshot" = "gnome";
      };
    };
  };

  networking = {
    hostName = "laptop_work";
    networkmanager.enable = true;
    hosts = {
      "192.168.1.52" = [ "forgejo.kix.lab" ];
      "127.0.0.1" = [ "grafana.lgtm.local" ]; # lgtm
    };
    wireless.iwd = {
      enable = false;
      settings = {
        General = {
          EnableNetworkConfiguration = true;
        };
        IPv6 = {
          Enabled = false;
        };
        Settings = {
          AutoConnect = false;
        };
      };
    };
  };
  boot = {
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

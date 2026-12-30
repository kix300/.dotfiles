{ _, ... }:
{
  flake.nixosModules.services = { pkgs, ... }: {
    services = {
      udev.enable = true;
      gvfs.enable = true;
      supergfxd.enable = true;
      printing.enable = true;
      upower.enable = true;
      dbus.enable = true;
      blueman.enable = true;
      pipewire = {
        enable = true;
        alsa.enable = true;
        alsa.support32Bit = true;
        #disable for now because of deprecated jack cause of impurity in ld_lib_path
        jack.enable = false;
        pulse.enable = true;
        wireplumber.enable = true;
      };
      libinput.enable = true;
      xserver = {
        enable = true;
        xkb = {
          layout = "us";
          variant = "";
        };
      };
      tailscale = {
        enable = true;
        useRoutingFeatures = "client";
        extraUpFlags = [ "--accept-routes" ];
      };
    };

    systemd.user.services.polkit-gnome-authentication-agent-1 = {
      description = "polkit-gnome-authentication-agent-1";
      wantedBy = [ "graphical-session.target" ];
      wants = [ "graphical-session.target" ];
      after = [ "graphical-session.target" ];
      serviceConfig = {
        Type = "simple";
        ExecStart = "${pkgs.polkit_gnome}/libexec/polkit-gnome-authentication-agent-1";
        Restart = "on-failure";
        RestartSec = 1;
        TimeoutStopSec = 10;
      };
    };
  };
}

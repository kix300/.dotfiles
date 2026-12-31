{ self, ... }:
{
  flake.nixosModules.hyprland = { pkgs, ... }: {
    imports = [ self.nixosModules.noctalia ];
    programs.hyprland = {
      portalPackage = pkgs.xdg-desktop-portal-hyprland;
      enable = true;
      withUWSM = true;
      xwayland.enable = true;
    };
    systemd = {
      user.services = {
        xdg-desktop-portal-hyprland = {
          enable = true;
          wantedBy = [ "graphical-session.target" ];
          after = [ "graphical-session.target" ];
        };

        xdg-desktop-portal = {
          enable = true;
          wantedBy = [ "graphical-session.target" ];
          after = [ "graphical-session.target" ];
        };
      };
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

    environment.systemPackages = with pkgs; [
      hyprshot
    ];

  };

  flake.modules.homeManager.hyprland = { pkgs, ... }: {
    wayland.windowManager.hyprland = {
      enable = true;
      systemd.enable = false;
      configType = "lua";
      extraConfig = builtins.readFile ./conf/hyprland.lua;
    };
    systemd.user.services.xdg-desktop-portal-hyprland = {
      Unit = {
        Description = "XDG Desktop Portal Hyprland";
        PartOf = [ "graphical-session.target" ];
        After = [ "graphical-session.target" ];
      };
      Service = {
        Type = "dbus";
        BusName = "org.freedesktop.impl.portal.desktop.hyprland";
        ExecStart = "${pkgs.xdg-desktop-portal-hyprland}/libexec/xdg-desktop-portal-hyprland";
        Restart = "on-failure";
        RestartSec = 5;
      };
      Install = {
        WantedBy = [ "graphical-session.target" ];
      };
    };
  };
}

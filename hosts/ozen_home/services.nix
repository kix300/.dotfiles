{
  lib,
  pkgs,
  ...
}:
{
  services = {
    displayManager = {
      noctalia-greeter = {
        enable = true;
        cursorTheme = {
          package = pkgs.bibata-cursors;
          name = "Bibata-Modern-Ice";
        };
        settings = {
          cursor.size = 24;
          keyboard.layout = "us";
          appearance = {
            scheme = "Synced";
            theme_mode = "light";
          };
        };
      };
      sddm.enable = lib.mkForce false;
      gdm.enable = lib.mkForce false;
    };
    thermald.enable = lib.mkForce false;
    xserver = {
      enable = lib.mkForce false;
    };
    desktopManager.plasma6.enable = lib.mkForce false;
    desktopManager.gnome.enable = lib.mkForce false;
  };

  systemd = {
    sleep.settings.Sleep = {
      AllowSuspend = "no";
      AllowHibernation = "no";
      AllowSuspendThenHibernate = "no";
      AllowHybridSleep = "no";
    };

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
}

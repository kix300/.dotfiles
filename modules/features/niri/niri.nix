{ self, ... }:
{
  flake.nixosModules.niri = { pkgs, lib, ... }: {
    imports = [ self.nixosModules.noctalia ];
    programs.niri = {
      enable = true;
      useNautilus = true;
    };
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

    environment.systemPackages = with pkgs; [
      xwayland-satellite
      xwayland
      nautilus
    ];
  };

  flake.modules.homeManager.niri = {
    xdg.configFile."niri/config.kdl".source = conf/config.kdl;
  };
}

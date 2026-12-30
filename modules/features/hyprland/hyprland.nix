{ _, ... }:
{
  flake.nixosModules.hyprland = { pkgs, ... }: {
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

  };

  flake.modules.homeManager.hyprland = {
    wayland.windowManager.hyprland = {
      enable = true;
      systemd.enable = false;
      configType = "lua";
      extraConfig = builtins.readFile ./conf/hyprland.lua;
    };
  };
}

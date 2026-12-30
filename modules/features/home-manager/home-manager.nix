{ _, ... }:
{

  flake.modules.homeManager.base = { pkgs, ... }: {
    imports = [
      ./_programs
    ];

    home = {
      pointerCursor = {
        enable = true;
        gtk.enable = true;
        x11.enable = true;
        name = "Bibata-Modern-Ice";
        package = pkgs.bibata-cursors;
        size = 24;
      };
    };
    programs = {
      ncspot.enable = true;
      home-manager.enable = true;
      git = {
        signing.format = "openpgp";
        settings.user.name = "kix300";
        settings.user.email = "kixwalkiki@gmail.com";
      };
    };

    home.stateVersion = "23.11";
  };
}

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
    };
  };

  systemd = {
    sleep.settings.Sleep = {
      AllowSuspend = "no";
      AllowHibernation = "no";
      AllowSuspendThenHibernate = "no";
      AllowHybridSleep = "no";
    };

  };
}

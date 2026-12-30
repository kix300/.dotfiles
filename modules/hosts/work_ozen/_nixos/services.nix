{ pkgs, ... }:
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
          initial_session = {
            command = "niri-session";
            user = "ozen_work";
          };
          appearance = {
            scheme = "Synced";
            theme_mode = "light";
          };
        };
      };
      sddm.enable = false;
      gdm.enable = false;
    };
    xserver.displayManager.lightdm.enable = false;
    printing.enable = true;
    asusd.enable = true;
    power-profiles-daemon.enable = true;
    logind.settings.Login.HandleLidSwitch = "ignore";
  };
}

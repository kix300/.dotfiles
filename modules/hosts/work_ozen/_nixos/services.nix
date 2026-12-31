{ _, ... }:
{
  services = {
    displayManager = {
      noctalia-greeter = {
        settings = {
          initial_session = {
            command = "niri-session";
            user = "ozen_work";
          };
        };
      };
    };
    printing.enable = true;
    asusd.enable = true;
    power-profiles-daemon.enable = true;
    logind.settings.Login.HandleLidSwitch = "ignore";
  };
}

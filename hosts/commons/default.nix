{ pkgs, ... }:

{
  imports = [
    ./packages.nix
    ./programs.nix
    ./services.nix
    ./virtualisation/libvirt.nix
    ./virtualisation/docker.nix
  ];
  environment.variables.EDITOR = "nvim";
  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];
  boot = {
    loader = {
      systemd-boot.enable = true;
      efi.canTouchEfiVariables = true;
    };
  };

  # kix conf of nixvim
  kixvim.enable = true;
  console.useXkbConfig = true;
  hardware = {
    #luminausité de l'ecran
    i2c.enable = true;
    bluetooth = {
      enable = true;
      powerOnBoot = true;
      settings = {
        LE = {
          MinConnectionInterval = 16;
          MaxConnectionInterval = 16;
          ConnectionLatency = 10;
          ConnectionSupervisionTimeout = 100;
        };
        General = {
          Experimental = true;
        };
        Policy = {
          AutoEnable = true;
        };
      };
    };
    graphics = {
      enable = true;
    };
  };

  time.timeZone = "Europe/Paris";

  i18n = {
    defaultLocale = "en_US.UTF-8";
    extraLocaleSettings = {
      LC_ADDRESS = "fr_FR.UTF-8";
      LC_IDENTIFICATION = "fr_FR.UTF-8";
      LC_MEASUREMENT = "fr_FR.UTF-8";
      LC_MONETARY = "fr_FR.UTF-8";
      LC_NAME = "fr_FR.UTF-8";
      LC_NUMERIC = "fr_FR.UTF-8";
      LC_PAPER = "fr_FR.UTF-8";
      LC_TELEPHONE = "fr_FR.UTF-8";
      LC_TIME = "fr_FR.UTF-8";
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
  security = {
    pki.certificateFiles = [ ./cert/rootCA.pem ];
    rtkit.enable = true;
    polkit.enable = true;
    polkit.extraConfig = ''
      			polkit.addRule(function(action, subject) {
      					if (action.id == "org.freedesktop.policykit.exec" &&
      							action.lookup("program") == "${pkgs.gpu-screen-recorder}/bin/gsr-kms-server" &&
      							subject.isInGroup("video")) {
      					return polkit.Result.YES;
      					}
      					});
      		'';
    pam = {
      services = {
        swaylock = { };
      };
    };
  };

  fonts.packages = with pkgs; [
    fira-code
    fira-code-symbols
    nerd-fonts.fira-code
  ];
}

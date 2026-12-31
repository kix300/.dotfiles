{ _, ... }:
{
  flake.nixosModules.steam = { pkgs, lib, ... }: {
    programs = {
      steam = {
        enable = true;
        gamescopeSession.enable = true;
      };
      gamescope = {
        enable = true;
        capSysNice = true;
      };
    };

    nixpkgs.config.allowUnfreePredicate =
      pkg:
      builtins.elem (lib.getName pkg) [
        # "nvidia-x11" "nvidia-settings"
        "android-studio"
        "steam"
        "steam-original"
        "steam-unwrapped"
        "steam-run"
      ];
  };
}

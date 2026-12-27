{ pkgs, ... }:
{
  nixpkgs.config.allowUnfree = true;
  users.users."ozen_work" = {
    isNormalUser = true;
    description = "ozen_work";
    extraGroups = [
      "networkmanager"
      "wireshark"
      "wheel"
      "docker"
      "video"
      "audio"
      "libvirtd"
      "kvm"
    ];
    packages = with pkgs; [
      kitty
      wezterm
      cinny-desktop
      xwayland-satellite
      xwayland
      nautilus
      wireshark
      kdePackages.kpeople
      glib
      sshfs
    ];

  };
}

{ pkgs, ... }:
{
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
      nautilus
      wireshark
      glib
      sshfs
    ];

  };
}

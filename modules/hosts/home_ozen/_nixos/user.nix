{ _, ... }:
{
  users.extraGroups.vboxusers.members = [ "ozen wheel" ];
  users.users.ozen = {
    isNormalUser = true;
    description = "Killian";
    extraGroups = [
      "networkmanager"
      "wheel"
      "adbusers"
      "lp"
      "i2c"
      "docker"
      "video"
      "audio"
      "jackaudio"
      "libvirtd"
      "kvm"
    ];
  };
}

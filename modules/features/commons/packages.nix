{ inputs, ... }:
{
  flake.nixosModules.packages = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      vim
      fish
      clang
      clang-tools
      ddcutil
      gnumake
      ghostty
      iwgtk
      libbsd
      libclang
      libgcc
      libgccjit
      pnpm
      asusctl
      valgrind
      util-linux
      bluez
      btop-cuda
      brightnessctl
      clang-tools
      comma
      cmake
      gh
      matugen
      hyprshot
      kitty
      vesktop
      loupe
      lua
      pavucontrol
      thunar
      wayvnc
      inputs.zen-browser.packages."${stdenv.hostPlatform.system}".default
      inputs.noctalia.packages.${pkgs.stdenv.hostPlatform.system}.default

      #ozen
      obs-studio
      obsidian
      tmux
      uv
      qemu_kvm
      libvirt
      virt-manager
      virtiofsd

      #parce que home ne fonctionne pas je sais pas pk pour secretspec
      secretspec
      # temporary fix because of sqlite leak
      (bws.overrideAttrs (old: {
        buildInputs = (old.buildInputs or [ ]) ++ [ pkgs.sqlite ];
        nativeBuildInputs = (old.nativeBuildInputs or [ ]) ++ [ pkgs.pkg-config ];
      }))
      bitwarden-cli

      #tailscale
      jq

      nixfmt
      #dns
      dig
    ];
  };
}

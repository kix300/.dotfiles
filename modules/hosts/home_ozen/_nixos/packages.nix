{
  pkgs,
  ...
}:
{
  environment.systemPackages = with pkgs; [

    #skylander
    cemu
    dolphin-emu

    aapt
    adbtuifm
    adwaita-icon-theme
    aircrack-ng
    android-tools
    apktool
    appimage-run
    awww

    #guitar
    ardour
    lsp-plugins
    gxplugins-lv2
    calf
    tamgamp-lv2
    neural-amp-modeler-lv2
    bear
    distrobox
    fd
    glfw
    godot
    gpu-screen-recorder
    jack2
    kdePackages.qtsvg
    kdePackages.qtwayland
    kdePackages.qtdeclarative
    lshw
    # n8n
    mpv
    nil
    nodejs
    ntfs3g
    openjdk
    prismlauncher
    python3
    qjackctl
    r2modman
    signal-desktop
    supabase-cli
    swaylock-fancy
    telegram-desktop
    vimPlugins.nvim-treesitter-parsers.qmljs
    wine
    wofi

    #microphone
    easyeffects

    # game
    heroic

  ];
}

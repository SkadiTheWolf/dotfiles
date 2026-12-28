{
  pkgs,
  inputs,
  asm-simulator,
  hades,
  mars-mips,
  ...
}: {
  home.packages = with pkgs; [
    kitty
    git
    git-crypt
    gnupg
    nano
    zsh
    wev

    yazi
    rofi
    papirus-icon-theme
    mako
    networkmanagerapplet

    gnome-keyring
    seahorse

    pavucontrol
    libnotify

    curl
    wget
    unzip

    file
    jq
    zoxide
    ffmpeg
    poppler
    imagemagick
    ueberzugpp
    mpv
    imv

    ripgrep
    fd
    fzf
    bat
    btop
    lazygit

    texliveFull
    texstudio

    go
    gopls
    gotools
    fyne

    python3
    pyright

    direnv
    nix-direnv
    alejandra

    playerctl
    brightnessctl

    anki

    inputs.sasm.packages.x86_64-linux.default
    nasm

    rustup

    androidStudioPackages.dev

    eclipses.eclipse-java
    #openjdk

    gdb

    codeblocks
    glib
    gtk4.dev

    vscode
    vscode-extensions.ecmel.vscode-html-css

    usbutils

    meld

    sqlitebrowser

    nethack

    # JAVA
    #jdk8
    #jdk17
    #jdk21
    jdk25
    maven

    asm-simulator
    hades
    mars-mips

    inputs.claude-desktop-nix.packages.x86_64-linux.default
  ];

  programs.direnv.enable = true;
  programs.direnv.nix-direnv.enable = true;
}

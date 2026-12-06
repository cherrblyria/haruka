{
  pkgs,
  config,
  inputs,
  ...
}:
let
  gamePkgs = inputs.nix-gaming.packages.${pkgs.stdenv.hostPlatform.system};
  spicePkgs = inputs.spicetify-nix.legacyPackages.${pkgs.stdenv.hostPlatform.system};
in
{
  environment.systemPackages = with pkgs; [
    # CLI/TUI
    fd
    jq
    eza
    fzf
    ncdu
    wget
    ripgrep
    imagemagick

    # Desktop Apps
    krita
    blender
    czkawka
    vesktop
    blockbench
    brave-origin

    # Games
    (gamePkgs.osu-stable.override {
      tricks = [
        "gdiplus"
        "dotnet48"
        "meiryo"
      ];
      useGameMode = true;
      inherit (gamePkgs) wine-discord-ipc-bridge;
    })
    inputs.freesmlauncher.packages.${pkgs.stdenv.hostPlatform.system}.default

    # Gnome-ish
    loupe
    papers
    decibels
    showtime
    snapshot
    pavucontrol
    gnome-clocks
    gnome-calculator
    gnome-text-editor

    # GTK
    gtk3
    gtk4
    gobject-introspection

    # Dev
    (python3.withPackages (
      ps: with ps; [
        tomlkit
        pygobject3
        dbus-python
      ]
    ))
    gh
    uv

    # LSP
    markdown-oxide
    nil
    nixd
    nixfmt

    # Archive
    p7zip
    unzip
    zip

    # GSteamer
    gst_all_1.gst-libav
    gst_all_1.gstreamer
    gst_all_1.gst-plugins-bad
    gst_all_1.gst-plugins-base
    gst_all_1.gst-plugins-good
    gst_all_1.gst-plugins-ugly

    # Drive
    udiskie
    udisks2
    util-linux
    smartmontools

    # Media
    resvg
    ffmpeg
    poppler
    ffmpegthumbnailer
    webp-pixbuf-loader
  ];

  programs = {
    fish.enable = true; # Shell
    luciole.enable = true; # File Manager

    # Games
    gamemode.enable = true;
    steam = {
      enable = true;
      remotePlay.openFirewall = true;
      gamescopeSession.enable = true;
      extraCompatPackages = with pkgs; [
        proton-ge-bin
      ];
    };

    # Spicetify
    spicetify = {
      enable = true;
      wayland = true;
      windowManagerPatch = true;
      theme = spicePkgs.themes.text;
      colorScheme = "RosePineDawn";
      enabledExtensions = with spicePkgs.extensions; [
        shuffle
        adblockify
        hidePodcasts
        aiBandBlocker
        copyToClipboard
        autoSkipExplicit
      ];
      enabledCustomApps = with spicePkgs.apps; [
        lyricsPlus
        ncsVisualizer
      ];
      enabledSnippets = [
        "pointer"
        "prettyLyrics"
        "removeGradient"
        "modernScrollbar"
      ];
    };

    # Nix/NixOS
    nix-ld.enable = true;
    nh = {
      enable = true;
      flake = "${config.users.users.cherr.home}/haruka";
      clean = {
        dates = "saturday";
        enable = true;
        extraArgs = "--keep 3";
      };
    };
  };
}

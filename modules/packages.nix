{
  pkgs,
  config,
  inputs,
  ...
}:
let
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
    discord
    vencord
    blockbench
    brave-origin

    # Games
    inputs.freesmlauncher.packages.${pkgs.stdenv.hostPlatform.system}.default
    osu-lazer-bin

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
    glib
    gsettings-desktop-schemas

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
    fish.enable = true;
    luciole.enable = true;
    sonora.enable = true;
    dconf.enable = true;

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
      enabledExtensions = with spicePkgs.extensions; [
        shuffle
        adblockify
        hidePodcasts
        aiBandBlocker
        copyToClipboard
      ];
      enabledCustomApps = with spicePkgs.apps; [
        lyricsPlus
      ];
      enabledSnippets = [
        "pointer"
        "removeGradient"
        "modernScrollbar"
      ];
    };

    # Nix/NixOS
    nix-ld.enable = true;
    tack = {
      enable = true;
      nixConfTokens = true;
    };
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

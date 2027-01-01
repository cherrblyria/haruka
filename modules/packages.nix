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
    ncdu
    wget
    imagemagick

    # Desktop Apps
    krita
    blender
    czkawka
    blockbench
    brave-origin

    # Games
    osu-lazer-bin
    inputs.freesmlauncher.packages.${pkgs.stdenv.hostPlatform.system}.default

    # Gnome-ish
    glib
    loupe
    papers
    decibels
    celluloid
    snapshot
    pavucontrol
    gsettings-desktop-schemas

    # GTK
    gtk3
    gtk4
    gobject-introspection

    # Dev
    gh
    uv
    (python3.withPackages (
      ps: with ps; [
        tomlkit
        pygobject3
        dbus-python
      ]
    ))

    # LSP
    nil
    nixd
    nixfmt
    markdown-oxide

    # Archive
    zip
    p7zip
    unzip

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
    dconf.enable = true;
    luciole.enable = true;

    # Games
    gamemode.enable = true;
    steam = {
      enable = true;
      remotePlay.openFirewall = true;
      gamescopeSession.enable = true;
      extraCompatPackages = with pkgs; [ proton-ge-bin ];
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

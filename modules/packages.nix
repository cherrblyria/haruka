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
    # Utilities
    ncdu
    p7zip
    unzip
    wget
    zip
    mpv
    zathura

    # Desktop Apps
    blender
    blockbench
    brave-origin
    czkawka
    krita

    # Games
    inputs.freesmlauncher.packages.${pkgs.stdenv.hostPlatform.system}.default
    osu-lazer-bin

    # GNOME
    loupe
    pavucontrol
    snapshot

    # Development & Tooling
    gh
    uv
    (python3.withPackages (
      ps: with ps; [
        dbus-python
        pygobject3
        tomlkit
      ]
    ))

    # Language Servers & Formatters
    markdown-oxide
    nil
    nixd
    nixfmt

    # Media
    ffmpeg
    ffmpegthumbnailer
    imagemagick
    poppler
    resvg
    webp-pixbuf-loader

    # Drives
    smartmontools
    udiskie
    udisks2
    util-linux

    # Libraries
    glib
    gobject-introspection
    gsettings-desktop-schemas
    gtk3
    gtk4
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

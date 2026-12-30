{ config, pkgs, ... }:
{
  services = {
    dbus.enable = true;

    # UDev
    udev.packages = [
      (pkgs.writeTextFile {
        name = "gravastar-webhid-rules";
        text = ''
          KERNEL=="hidraw*", ATTRS{idVendor}=="3554", ATTRS{idProduct}=="fa09", TAG+="uaccess"
          KERNEL=="hidraw*", ATTRS{idVendor}=="258a", ATTRS{idProduct}=="010c", TAG+="uaccess"
        '';
        destination = "/etc/udev/rules.d/72-gravastar-webhid.rules";
      })
    ];

    # Audio
    pulseaudio.enable = false;
    pipewire = {
      enable = true;
      pulse.enable = true;
      alsa = {
        enable = true;
        support32Bit = true;
      };
    };

    # Games
    flatpak.enable = true;
    sunshine = {
      enable = true;
      autoStart = false;
      openFirewall = true;
    };

    # Xorg
    libinput.enable = true;
    xserver = {
      enable = false;
      xkb.layout = "us,th";
    };

    # Disks
    gvfs.enable = true;
    udisks2.enable = true;

    # Power
    upower.enable = true;
    power-profiles-daemon.enable = true;

    # NCRO
    ncro = {
      enable = true;
      port = 8081;
      openFirewall = true;
      settings = {
        server.listen = ":8081";
        upstreams = [
          {
            url = "https://cache.nixos.org";
            priority = 10;
            public_key = "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=";
          }
          {
            url = "https://ncro.cachix.org";
            priority = 20;
            public_key = "ncro.cachix.org-1:xTDe41J3muUG8EH8Soe6HI4RZcWkEZd3Vhg+M6abUis=";
          }
          {
            url = "https://noctalia.cachix.org";
            priority = 20;
            public_key = "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4=";
          }
          {
            url = "https://umbrielmod.cachix.org";
            priority = 20;
            public_key = "umbrielmod.cachix.org-1:WMTTmNJ7smWSSSuYC3l/J760gSsqRrAzBpF+BenWFJU=";
          }
          {
            url = "https://freesmlauncher-nix.cachix.org";
            priority = 20;
            public_key = "freesmlauncher-nix.cachix.org-1:nsRIbz74zh54nqjYmHSTrCrAYX731hKK3dmAY6plXiM=";
          }
          {
            url = "https://sonora.cachix.org";
            priority = 20;
            public_key = "sonora.cachix.org-1:qbPeDsvZPbwUWHpQS5Oe0bjz5oHAVscHem+MCzwrc9Q=";
          }
        ];
      };
    };

    # Keyd
    keyd = {
      enable = true;
      keyboards =
        let
          commonMain = {
            capslock = "leftcontrol"; # Capslock to Ctrl
            "leftshift+rightshift" = "capslock"; # Both shift to Capslock
            leftcontrol = "grave"; # Ctrl to Grave (`)

            # Swap Super and Alt
            leftmeta = "leftalt";
            leftalt = "leftmeta";

            # I don't why but this make it actually RIGHT keys
            rightalt = "rightalt";
            rightshift = "rightshift";
            rightcontrol = "rightcontrol";
          };
        in
        {
          default = {
            ids = [
              "258a:002a"
              "0001:0001"
            ];
            settings.main = commonMain;
          };

          nubwoX68Krueger = {
            ids = [ "258a:002a" ];
            settings.main = commonMain // {
              # Custom right side keys
              home = "delete";
              delete = "sysrq";
              pageup = "volumeup";
              pagedown = "volumedown";
            };
          };
        };
    };

    # Syncthing
    syncthing = {
      enable = true;
      openDefaultPorts = true;

      user = "cherr";
      group = "users";
      dataDir = "${config.users.users.cherr.home}";

      settings = {
        gui.user = "cherr";

        devices = {
          "Phone".id = "Z37NBNQ-LV6FUGQ-QRG3X3F-XE3OXTD-4FPPGFO-YE6PMGQ-DJ6NGCB-ZFPXZQY";
          "Tablet".id = "7ZYRPOK-AJENNVR-JJFQG2A-NKX4HPY-MJNQQMU-3ADI5DV-DBIMFAY-ARZ3GAT";
        };

        folders = {
          "shared-dcim" = {
            id = "shared-dcim";
            label = "DCIM";
            path = "${config.services.syncthing.dataDir}/DCIM";
            ignorePatterns = [ ".git/" ];
            devices = [
              "Phone"
              "Tablet"
            ];
          };

          "shared-pics" = {
            id = "shared-pics";
            label = "Pictures";
            path = "${config.services.syncthing.dataDir}/Pictures";
            ignorePatterns = [ ".git/" ];
            devices = [
              "Phone"
              "Tablet"
            ];
          };

          "shared-docs" = {
            id = "shared-docs";
            label = "Documents";
            path = "${config.services.syncthing.dataDir}/Documents";
            ignorePatterns = [
              "**/.obsidian/community-plugins.json"
              ".git/"
            ];
            devices = [
              "Phone"
              "Tablet"
            ];
          };
        };
      };
    };
  };
}

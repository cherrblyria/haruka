{ mkSymlink, ... }:
{
  xdg.configFile = {
    "kritarc".source = mkSymlink "config/kritarc"; # Krita
    "btop/btop.conf".source = mkSymlink "config/btop/btop.conf"; # btop++
    "mimeapps.list".source = mkSymlink "config/mimeapps.list"; # MimeApps
    "starship.toml".source = mkSymlink "config/starship.toml"; # Starship
    "zed/settings.json".source = mkSymlink "config/zed/settings.json"; # Zed
    "umbriel/config.toml".source = mkSymlink "config/umbriel/config.toml"; # Umbriel
    "fastfetch/config.jsonc".source = mkSymlink "config/fastfetch/config.jsonc"; # Fastfetch
    "OpenTabletDriver/settings.json".source = mkSymlink "config/OpenTabletDriver/settings.json";

    # Yazi
    "yazi/yazi.toml".source = mkSymlink "config/yazi/yazi.toml";
    "yazi/theme.toml".source = mkSymlink "config/yazi/theme.toml";
    "yazi/keymap.toml".source = mkSymlink "config/yazi/keymap.toml";
  };

  xdg.stateFile = {
    # Noctalia
    "noctalia/settings.toml".source = mkSymlink "local/state/noctalia/settings.toml";
  };

  xdg.dataFile = {
    # Luciole scripts
    "luciole/scripts/Set As Wallpaper".source =
      mkSymlink "local/share/luciole/scripts/Set As Wallpaper";
  };
}

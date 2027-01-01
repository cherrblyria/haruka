{ mkSymlink, ... }:
{
  xdg.configFile = {
    "kritarc".source = mkSymlink "config/kritarc"; # Krita
    "btop/btop.conf".source = mkSymlink "config/btop/btop.conf"; # btop++
    "mimeapps.list".source = mkSymlink "config/mimeapps.list"; # MimeApps
    "zed/settings.json".source = mkSymlink "config/zed/settings.json"; # Zed
    "umbriel/config.toml".source = mkSymlink "config/umbriel/config.toml"; # Umbriel
    "fastfetch/config.jsonc".source = mkSymlink "config/fastfetch/config.jsonc"; # Fastfetch

    # Yazi
    "yazi/yazi.toml".source = mkSymlink "config/yazi/yazi.toml";
    "yazi/theme.toml".source = mkSymlink "config/yazi/theme.toml";
    "yazi/keymap.toml".source = mkSymlink "config/yazi/keymap.toml";
  };

  xdg.stateFile = {
    # Noctalia
    "noctalia/settings.toml".source = mkSymlink "local/state/noctalia/settings.toml";
  };
}

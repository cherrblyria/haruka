{
  nixpkgs.overlays = [
    (final: prev: {
      # Mizuki Cursor
      mizuki-psekai-cursor = prev.runCommand "mizuki-psekai-cursor" { } ''
        mkdir -p $out/share/icons/mizuki-psekai-cursor
        cp -r ${../assets/cursors/mizuki-psekai-cursor}/* $out/share/icons/mizuki-psekai-cursor/
      '';

      # Blue Archive Sounds Theme
      blue-archive-sounds = prev.runCommand "blue-archive-sounds" { } ''
        mkdir -p $out/share/sounds/blue-archive-sounds
        cp -r ${../assets/sounds/blue-archive-sounds}/* $out/share/sounds/blue-archive-sounds/
      '';

      haruka-font-pack = prev.runCommand "haruka-font-pack" { } ''
        mkdir -p $out/share/fonts/truetype
        cp -r ${../assets/fonts}/* $out/share/fonts/truetype/
      '';
    })
  ];
}

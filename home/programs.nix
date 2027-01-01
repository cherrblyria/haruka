{ pkgs, config, ... }:
{
  programs = {
    btop.enable = true;
    cava.enable = true;
    fastfetch.enable = true;

    yazi = {
      enable = true;
      enableFishIntegration = true;
    };
    zoxide = {
      enable = true;
      enableFishIntegration = true;
    };

    starship = {
      enable = true;
      enableFishIntegration = true;
      settings = {
        add_newline = true;
        format = "$directory$git_branch$fill$cmd_duration\n $character\n";

        character = {
          error_symbol = "[ ](bold fg:red)";
          success_symbol = "[ ](bold fg:blue)";
        };

        cmd_duration = {
          format = "[](bold fg:yellow)[󰪢 $duration](bold bg:yellow fg:black)[](bold fg:yellow)";
          min_time = 1000;
        };

        directory = {
          format = "[](bold fg:green)[󰉋 → $path]($style)[](bold fg:green)";
          home_symbol = " ";
          read_only = "  ";
          style = "bg:green fg:black";
          truncation_length = 2;
          truncation_symbol = "••/";
          substitutions = {
            Desktop = "  ";
            Documents = "  ";
            Downloads = "  ";
            GitHub = " 󰊤 ";
            Music = " 󰎈 ";
            Pictures = "  ";
            Videos = "  ";
          };
        };

        fill = {
          style = "fg:245";
          symbol = " ";
        };

        git_branch = {
          format = " 󰜥 [](bold fg:cyan)[$symbol $branch(:$remote_branch)](fg:black bg:cyan)[ ](bold fg:cyan)";
          style = "bg:cyan";
          symbol = "󰘬";
          truncation_length = 12;
          truncation_symbol = "";
        };

        git_commit = {
          commit_hash_length = 4;
          tag_symbol = " ";
        };

        git_state = {
          cherry_pick = "[🍒 PICKING](bold red)";
          format = "[($state( $progress_current of $progress_total))]($style) ";
        };

        git_status = {
          ahead = " 🏎💨 ";
          behind = " 😰 ";
          conflicted = " 🏳 ";
          deleted = " 🗑 ";
          diverged = " 😵 ";
          modified = " 📝 ";
          renamed = " ✍️ ";
          staged = "[++($count)](green)";
          stashed = " 📦 ";
          untracked = " 🤷 ‍";
        };

        hostname = {
          disabled = false;
          format = "[•$hostname](bg:cyan bold fg:black)[](bold fg:cyan)";
          ssh_only = false;
          trim_at = ".companyname.com";
        };

        line_break.disabled = false;
        memory_usage.disabled = true;
        package.disabled = true;
        time.disabled = true;

        username = {
          disabled = false;
          format = "[](bold fg:cyan)[$user]($style)";
          show_always = true;
          style_root = "red bold";
          style_user = "bold bg:cyan fg:black";
        };
      };
    };

    git = {
      enable = true;
      signing = {
        key = "${config.home.homeDirectory}/.ssh/id_ed25519.pub";
        signByDefault = true;
        format = "ssh";
        allowedSigners = ''
          cherrblyria@gmail.com ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIBh6IyI7PjyYW9ykDc3MFVDmsKbeHagS2xR4HsAEgWG6
        '';
      };
      settings = {
        user = {
          name = "cherrblyria";
          email = "cherrblyria@gmail.com";
        };
      };
    };

    fish = {
      enable = true;
      interactiveShellInit = ''
        source "${config.xdg.configHome}/fzf/themes/noctalia.fish"
        set fish_greeting
        fastfetch
      '';
      functions = {
        yc = ''
          set -l tmp (mktemp -t "yazi-chooser.XXXXXX")
          command yazi $argv --chooser-file="$tmp"
          if test -s "$tmp"
            echo (cat "$tmp")
            rm -f -- "$tmp"
          end
        '';
      };
      shellAliases = {
        # Eza
        ls = "eza -h  --icons --group-directories-first";
        la = "ls -A";
        l = "ls -lA";
        ll = "ls -l";
        lls = "ls -lA --total-size";
        lt = "ls -T";
        lat = "ls -TA";

        # Shortcuts
        cd = "z";
        c = "clear";
        cls = "clear && fastfetch";

        # Programs
        f = "fzf";
        g = "git";

        # File management
        mk = "touch";
        tch = "touch";
        mkd = "mkdir";
        mkdir = "mkdir -pv";
        cp = "cp -i";
        mv = "mv -i";
        rm = "rm -i";

        grep = "grep --color=auto";
        rg = "rg --color=always";
      };
      shellAbbrs = {
        def = "find . -type f -empty -delete";
        ded = "find . -type d -empty -delete";
        dbl = "find . -xtype l -delete";

        fef = "find . -type f -empty";
        fed = "find . -type d -empty";
        fbl = "find . -xtype l";
      };
    };

    # Desktop Apps
    discord = {
      enable = true;
      package = (
        pkgs.discord.override {
          withVencord = true;
        }
      );
    };

    obsidian = {
      enable = true;
      cli.enable = true;
      package = pkgs.obsidian.override {
        commandLineArgs = "--password-store=gnome-libsecret";
      };
    };

    zed-editor = {
      enable = true;
      defaultEditor = true;
    };

    kitty = {
      enable = true;
      font = {
        name = "CaskaydiaCove Nerd Font";
        size = 12;
      };
      settings = {
        force_ltr = "yes";

        cursor_shape = "block";
        cursor_shape_unfocused = "hollow";
        cursor_blink_interval = "-1";
        cursor_trail = "1";
        cursor_trail_decay = "0.1 0.4";
        cursor_trail_start_threshold = "2";

        scrollback_lines = "2000";

        remember_window_size = "yes";
        initial_window_width = "640";
        initial_window_height = "400";

        window_margin_width = "0";
        window_padding_width = "0 16";
        resize_in_steps = "no";
        confirm_os_window_close = "0";

        background_opacity = "1.0";
        background_blur = "0";

        include = "${config.xdg.configHome}/kitty/themes/noctalia.conf";
      };
      enableGitIntegration = true;
      shellIntegration.enableFishIntegration = true;
    };
  };
}

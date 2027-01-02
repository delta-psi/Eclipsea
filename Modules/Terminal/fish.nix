
{ lib, pkgs, machine, darwin, config, ... }:

{

  programs.fish = {
    enable = true;
    interactiveShellInit = ''

      # Disbale greeting
      set fish_greeting

      # Auto start Hyprland
      if status is-login
        if test -z "$DISPLAY" -a "XDG_VTNR" = 1
          exec start-hyprland
        end
      end

      # Fastfetch only on first/only kitty instance
      if set -q KITTY_PID; and not set -q NVIM
        set -l marker "$XDG_RUNTIME_DIR/fastfetch-kitty-pid"
        if not test -f $marker; or not kill -0 (cat $marker) 2>/dev/null
          echo $KITTY_PID > $marker
          fastfetch && echo 
        end
      end

      # ----- Functions -----

      function git_commit
        read --prompt "echo 'Commit Message: '" input
        git add . && git commit -m $input
      end 

      function music_download
        yt-dlp --cookies-from-browser "firefox:$HOME/.config/zen/$USER" -f "ba/b" -x --audio-format m4a --audio-quality 0 --embed-metadata --embed-thumbnail --parse-metadata "title:%(artist)s - %(title)s" $argv[1]
      end

      function mkcd 
        mkdir -p $argv[1] && cd $argv[1]
      end

      # ----- Integrations -----

      # Integrade zoxide
      zoxide init fish | source

      # Integrate pay-respects
      pay-respects fish | source
    '';

    shellAliases = {
      ls = "nu -c ls";
      la = "nu -c \"ls -a\"";
      reload = "cd ~ && clear && fastfetch && echo";
      hr = "hyprctl reload";
      qr = "qs -c Eclipsea-Shell kill && qs -d -c Eclipsea-Shell";
      ec = "cd ~/Configs/Eclipsea && tree -d";
      rebuild = (if darwin then "nh darwin switch . -H ${machine}" else "nh os switch . -H ${machine}");
      build = "nh os boot . -H ${machine}";
      clean = "nh clean all --keep 5 --keep-since 7d --optimise";
      wifi = "wifitui --theme=${config.xdg.configHome}/wifitui/matugen.toml";
      ww = "z Wallpapers && y";
      md = "music_download";
      chat = "sudo systemctl start llama-cpp";
      endchat = "sudo systemctl stop llama-cpp";
      aistatus = "systemctl status llama-cpp --no-pager";
      vpn = "sudo vortix";
      pm-performance = "powerprofilesctl set performance";
      pm-balance = "powerprofilesctl set balanced";
      pm-eco = "powerprofilesctl set power-saver";

      # bellSound = "${pkgs.sound-theme-freedesktop}/share/sounds/freedesktop/stereo/bell.oga";
      # bellScript = pkgs.writeShellScript "kitty-bell" ''
      #   ${pkgs.pipewire}/bin/pw-play "${bellSound}" &>/dev/null &
      # '';


      # Git
      gf = "git fetch";
      gs = "git status";
      gc = "git_commit";
      gp = "git push";

      # Fun stuff
      idle = "terminal-rain --lightning-color magenta --speed fast --thunder";
      clk = "era";

      # Projects & misc
      magpy = "cd ~/Projects/Magpy";

    # } // lib.optionalAttrs darwin {
      # MARI Server
      # restart-chat = "sudo launchctl unload /Library/LaunchDaemons/org.nixos.devzat.plist && sudo launchctl load /Library/LaunchDaemons/org.nixos.devzat.plist";
    };

  };

}

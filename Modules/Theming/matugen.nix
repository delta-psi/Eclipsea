
{ inputs, config, ... }: 

{
  imports = [
    inputs.matugen.nixosModules.default
  ];

  xdg.configFile = {
    "matugen/templates/cava.ini".text = builtins.readFile ./Templates/cava.ini;
    "matugen/templates/kitty.conf".text = builtins.readFile ./Templates/kitty.conf;
    "matugen/templates/hypr.lua".text = builtins.readFile ./Templates/hypr.lua;
    "matugen/templates/hyprlock-colors.conf".text = builtins.readFile ./Templates/hyprlock-colors.conf;
    "matugen/templates/starship.toml".text = builtins.readFile ./Templates/starship.toml;
    "matugen/templates/yazi.toml".text = builtins.readFile ./Templates/yazi.toml;
    "matugen/templates/television.toml".text = builtins.readFile ./Templates/television.toml;
    "matugen/templates/wifitui.toml".text = builtins.readFile ./Templates/wifitui.toml;
    "matugen/templates/era.json".text = builtins.readFile ./Templates/era.json;
    "matugen/templates/spotify.ini".text = builtins.readFile ./Templates/spotify.ini;
    "matugen/templates/quickshell.json".text = builtins.readFile ./Templates/quickshell.json;
    "matugen/templates/btop.theme".text = builtins.readFile ./Templates/btop.theme;
    "matugen/templates/vesktop.css".text = builtins.readFile ./Templates/vesktop.css;
    "matugen/templates/gtk.css".text = builtins.readFile ./Templates/gtk.css;
    "matugen/templates/qtct.conf".text = builtins.readFile ./Templates/qtct.conf;
    "matugen/templates/zen-userContent.css".text = builtins.readFile ./Templates/zen-userContent.css;
    "matugen/templates/zen-userChrome.css".text = builtins.readFile ./Templates/zen-userChrome.css;
    "matugen/templates/qutebrowser.py".text = builtins.readFile ./Templates/qutebrowser.py;
    "matugen/templates/vscode-colors".text = builtins.readFile ./Templates/vscode-colors;
    "matugen/templates/vscode-colors.json".text = builtins.readFile ./Templates/vscode-colors.json;
    # "matugen/templates/neovim-colors.vim".text = builtins.readFile ./Templates/neovim-colors.vim;
    "matugen/templates/zathurarc-colors".text = builtins.readFile ./Templates/zathurarc-colors;

    "matugen/post-hook-scripts/gtk-themes-reload.sh" = {
      text = ''
        #!/usr/bin/env bash

        current=$(gsettings get org.gnome.desktop.interface color-scheme)

        if [[ "$current" == "'prefer-dark'" ]]; then
            gsettings set org.gnome.desktop.interface color-scheme prefer-light
            gsettings set org.gnome.desktop.interface color-scheme prefer-dark
        else
            gsettings set org.gnome.desktop.interface color-scheme prefer-dark
            gsettings set org.gnome.desktop.interface color-scheme prefer-light
        fi
      '';
      executable = true;
    };
    "${config.xdg.configHome}/zen/chrome/userContent.css" = {
      text = ''
        @import url("/home/delta/.config/zen/chrome/zen-userContent.css")
      '';
      executable = true;
    };
    "${config.xdg.configHome}/zen/chrome/userChrome.css" = {
      text = ''
        @import url("/home/delta/.config/zen/chrome/zen-userChrome.css")
      '';
      executable = true;
    };

    "matugen/config.toml".text = ''
      [config]
      variant = "dark"
      type = "scheme-vibrant"
      # contrast = 0.5

      [templates.btop]
      input_path = '${config.xdg.configHome}/matugen/templates/btop.theme'
      output_path = '${config.xdg.configHome}/btop/themes/matugen.theme'
      post_hook = 'pkill -USR2 btop || true'

      [templates.cava]
      input_path = '${config.xdg.configHome}/matugen/templates/cava.ini'
      output_path = '${config.xdg.configHome}/cava/themes/matugen'
      post_hook = 'pkill -USR1 cava'

      [templates.era]
      input_path = '${config.xdg.configHome}/matugen/templates/era.json'
      output_path = '${config.xdg.configHome}/era/config.json'

      [templates.gtk3]
      input_path = '${config.xdg.configHome}/matugen/templates/gtk.css'
      output_path = '${config.xdg.configHome}/gtk-3.0/colors.css'
      post_hook = 'gsettings set org.gnome.desktop.interface gtk-theme ""; gsettings set org.gnome.desktop.interface gtk-theme adw-gtk3-{{mode}}'

      [templates.gtk4]
      input_path = '${config.xdg.configHome}/matugen/templates/gtk.css'
      output_path = '${config.xdg.configHome}/gtk-4.0/colors.css'
      post_hook = '${config.xdg.configHome}/matugen/post-hook-scripts/gtk-themes-reload.sh'
     
      [templates.hyprland]
      input_path = '${config.xdg.configHome}/matugen/templates/hypr.lua'
      output_path = '${config.xdg.configHome}/hypr/colors.lua'
      post_hook = 'hyprctl reload'

      [templates.hyprlock]
      input_path  = '${config.xdg.configHome}/matugen/templates/hyprlock-colors.conf'
      output_path = '${config.xdg.configHome}/hypr/hyprlock-colors.conf'

      [templates.kitty]
      input_path = '${config.xdg.configHome}/matugen/templates/kitty.conf'
      output_path = '${config.xdg.configHome}/kitty/themes/matugen.conf'
      post_hook = 'pkill -USR1 kitty'

      # [templates.nvim]
      # input_path = 'path/to/templates/nvim-colors.vim'
      # output_path = '~/.config/nvim/colors/matugen.vim'
      # post_hook = 'pkill -SIGUSR1 nvim'

      [templates.qt5ct]
      input_path = '${config.xdg.configHome}/matugen/templates/qtct.conf'
      output_path = '${config.xdg.configHome}/qt5ct/colors/matugen.conf'

      [templates.qt6ct]
      input_path = '${config.xdg.configHome}/matugen/templates/qtct.conf'
      output_path = '${config.xdg.configHome}/qt6ct/colors/matugen.conf'

      [templates.quickshell]
      input_path = '${config.xdg.configHome}/matugen/templates/quickshell.json'
      output_path = '~/.local/state/quickshell/generated/colors.json'

      [templates.qutebrowser]
      input_path = '${config.xdg.configHome}/matugen/templates/qutebrowser.py'
      output_path = '${config.xdg.configHome}/qutebrowser/matugen.py'
      post_hook = "pgrep -x qutebrowser >/dev/null && qutebrowser ':config-source' || true"

      [templates.spotify]
      input_path = '${config.xdg.configHome}/matugen/templates/spotify.ini'
      output_path = '${config.xdg.configHome}/spicetify/Themes/Sleek/color.ini'
      post_hook = 'pgrep -x spicetify >/dev/null || spicetify apply -n'

      [templates.starship]
      input_path = '${config.xdg.configHome}/matugen/templates/starship.toml'
      output_path = '${config.xdg.configHome}/starship.toml'

      [templates.television]
      input_path = '${config.xdg.configHome}/matugen/templates/television.toml'
      output_path = '${config.xdg.configHome}/television/themes/matugen.toml'

      [templates.vesktop]
      input_path = '${config.xdg.configHome}/matugen/templates/vesktop.css'
      output_path = '${config.xdg.configHome}/vesktop/themes/midnight-discord.css'

      [templates.vscode-raw]
      input_path = '${config.xdg.configHome}/matugen/templates/vscode-colors'
      output_path = '${config.home.homeDirectory}/.cache/matugen/vscode-colors'

      [templates.vscode-json]
      input_path = '${config.xdg.configHome}/matugen/templates/vscode-colors.json'
      output_path = '${config.home.homeDirectory}/.cache/matugen/vscode-colors.json'

      # [templates.positron]
      # input_path = '${config.xdg.configHome}/matugen/templates/vscode-colors.json'
      # output_path = '${config.home.homeDirectory}/.positron/extensions/haikalllp.matugen-theme/themes/matugen.json'

      [templates.yazi]
      input_path = '${config.xdg.configHome}/matugen/templates/yazi.toml'
      output_path = '${config.xdg.configHome}/yazi/theme.toml'
      post_hook = 'ya emit-to 0 app:theme'

      [templates.zathura]
      input_path = '${config.xdg.configHome}/matugen/templates/zathurarc-colors'
      output_path = '${config.xdg.configHome}/zathura/zathurarc'
      
      # [templates.steam]
      # input_path = 'path/to/template'
      # output_path = '~/.config/AdwSteamGtk/custom.css'
      # post_hook =  'adwaita-steam-gtk -i'
      #
      # [templates.obs]
      # input_path = 'path/to/template'
      # output_path = '~/.config/obs-studio/themes/matugen.obt'
      #
      # [templates.obsidian]
      # input_path = 'path/to/template'
      # output_path = 'yourOwnPath/to/obsidianVault/.obsidian/snippets/matugen.css'

      [templates.wifitui]
      input_path = '${config.xdg.configHome}/matugen/templates/wifitui.toml'
      output_path = '${config.xdg.configHome}/wifitui/matugen.toml'

      [templates.neovim]
      input_path = "${config.xdg.configHome}/matugen/templates/nvim-colors.json"
      output_path = "${config.xdg.configHome}/matugen/themes/nvim-colors.json"
      post_hook = "pkill -SIGUSR1 nvim"

      # [templates.nvim]
      # input_path = '${config.xdg.configHome}/matugen/templates/neovim-colors.vim'
      # output_path = '${config.xdg.configHome}/nvim/colors/matugen.vim'
      # post_hook = 'pkill -SIGUSR1 nvim'

      [templates.zen-userchrome]
      input_path = '${config.xdg.configHome}/matugen/templates/zen-userChrome.css'
      output_path = '${config.xdg.configHome}/zen/chrome/zen-userChrome.css'

      [templates.zen-usercontent]
      input_path = '${config.xdg.configHome}/matugen/templates/zen-userContent.css'
      output_path = '${config.xdg.configHome}/zen/chrome/zen-userContent.css'

    '';
  };
  
  programs = {
    matugen = {
      enable = true;
    };
  };

  dconf.settings."org/gnome/desktop/interface".color-scheme = "prefer-dark";
}

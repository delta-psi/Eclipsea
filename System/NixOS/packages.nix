
{ pkgs, inputs, ... }:

{
  environment = {
    systemPackages = with pkgs; [
      (zathura.override {
        plugins = [ zathuraPkgs.zathura_pdf_mupdf ];
      })
      # nushell
      wl-clipboard
      grim
      slurp
      wl-screenrec
      smassh
      # overskride
      # vesktop
      # spotube
      # stoat-desktop
      # cava
      wev
      hyprpicker
      playerctl
      # kdePackages.dolphin
      # thunar
      # thunar-volman
      # thunar-archive-plugin
      xfconf
      vial
      xdotool
      vlc
      meowpdf
      spotdl
      python313Packages.spotipyfree
      yt-dlp
      # mov-cli
      qbittorrent
      # beets
      # rmpc
      inputs.rmpc.packages.${pkgs.stdenv.hostPlatform.system}.default
      inputs.rmpc.packages.${pkgs.stdenv.hostPlatform.system}.rmpcd
      # mpd
      mpc
      deno
      ani-cli
      youtube-tui
      bluetui
      wiremix
      wifitui
      spicetify-cli
      rnote
      glow
      leaf-markdown-viewer # or mdfried 
      libnotify
      loaf
      trash-cli
      unicode-character-database
      wlogout
      # prismlauncher
      (pkgs.prismlauncher.override {
        jdks = [ pkgs.jdk25 pkgs.jdk21 pkgs.jdk17 pkgs.jdk8 ];
      })
      inputs.tuido.packages.${pkgs.stdenv.hostPlatform.system}.default
      inputs.mandible.packages.${pkgs.stdenv.hostPlatform.system}.default
      inputs.pi.packages.${pkgs.stdenv.hostPlatform.system}.default
      inputs.vortix.packages.${pkgs.stdenv.hostPlatform.system}.default
      wireguard-tools
      openvpn
      nftables

      nix-search-tv
      linecast 
      # myx
      # alsa-plugins
      lazyrsync
      serie
      # matcha 
      dooit # meh
      dooit-extras
      slides
      pomo # or pom
      mpv
      # intel-media-driver
      sqlite
      kittysay
      chroncal

      sweet-nova
      # sweet # Deprecated because of a dead dependency
      sweet-folders
      candy-icons
      nwg-look
      elegant-sddm
      adw-gtk3
      inputs.matugen.packages.${stdenv.hostPlatform.system}.default
      # inputs.noctalia.packages.${stdenv.hostPlatform.system}.default
      # inputs.caelestia-shell.packages.${stdenv.hostPlatform.system}.with-cli
      awww
      wallust
      quickshell
      qt6.qtdeclarative
      kdePackages.qt5compat
      qt5.qtdeclarative
      kdePackages.qtmultimedia
      kdePackages.qtsvg
      kdePackages.qtvirtualkeyboard
      qt5.qtgraphicaleffects
      kdePackages.qt6ct
      xdg-desktop-portal
      xdg-desktop-portal-wlr
      gsettings-desktop-schemas
      glib
      inputs.terminal-rain.packages.${stdenv.hostPlatform.system}.terminal-rain-lightning
      gtk3

      inputs.llm-agents.packages.${pkgs.stdenv.hostPlatform.system}.terminal-browser

    ];
  };

}

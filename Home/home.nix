# Home Manager Configuration

{ config, pkgs, githubTokenPath, ... }:

{
  imports = [
    ../Modules/HyprLua
    ../Modules/Theming
    ../Modules/Terminal
    ../Modules/Editors
    ../Modules/Music
    ../Modules/Browser
    ../Modules/Communication
    ../Modules/Gaming
    ../Modules/Utilities
    ../Modules/Agents
  ];

  home = {
    username = "delta";
    homeDirectory = "/home/delta";
    stateVersion = "25.05";
    pointerCursor = {
      enable = true;
      gtk.enable = true;
      package = pkgs.sweet-nova;
      name = "Sweet-cursors";
      size = 24;
    };

    sessionVariables = {
      EDITOR = "nvim";
    };

    packages = with pkgs; [
      sweet-nova
      sweet-folders
      candy-icons
    ];

    activation.setupGhAuth = config.lib.dag.entryAfter [ "writeBoundary" ] ''
      mkdir -p $HOME/.config/gh
      printf 'github.com:\n    user: delta-psi\n    oauth_token: %s\n    git_protocol: ssh\n' "$(cat ${githubTokenPath})" > $HOME/.config/gh/hosts.yml
      chmod 600 $HOME/.config/gh/hosts.yml
    '';
  };

  services = {
    udiskie = {
      enable = true;
      automount = true;
      notify = true;
    };
  };

  programs = {
    # Let home-manager manage itself
    home-manager.enable = true;
  };

}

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

    # file = {
    #   ".ssh/config" = {
    #     text = ''
    #       Host github.com
    #         HostName github.com 
    #         User git 
    #         IdentityFile ~/.ssh/github_ed25519
    #         IdentitiesOnly yes
    #     '';
    #   };
    # };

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
    # eza = {
    #   enable = true;
    #   git = true;
    #   icons = "always";
    #   colors = "always";
    #   enableFishIntegration = true;
    # };

    satty = {
      enable = true;
      # settings = {
        # general = {
        #   fullscreen = true;
        #   corner-roundness = 12;
        #   initial-tool = "brush";
        #   output-filename = "/tmp/test-%Y-%m-%d_%H:%M:%S.png";
        # };
        # color-palette = {
        #   palette = [ "#00ffff" "#a52a2a" "#dc143c" "#ff1493" "#ffd700" "#008000" ];
        # };
      # };
    };

    # fish.enable = true;

    # zathura = {
    #   enable = true;
    # };

    # git = {
    #   enable = true;
    #   settings = {
    #     user = {
    #       name = "delta-psi";
    #       email = "deltapsi.exe@proton.me";
    #     };
    #     init.defaultBranch = "main";
    #     push.autoSetupRemote = true;
    #   };
    # };
    #
    # gh = {
    #   enable = true;
    #   settings = {
    #     git_protocol = "ssh";
    #   };
    # };

    # direnv = {
    #   enable = true;
    #   nix-direnv = {
    #     enable = true;
    #   };
    #   enableFishIntegration = true;
    # };

    # ssh = {
    #   enable = true;
    #   enableDefaultConfig = false;
    #   settings = {
    #     "github.com" = {
    #       hostname = "github.com";
    #       user = "git";
    #       identityFile = "~/.ssh/github_ed25519";
    #       identitiesOnly = true;
    #     };
    #     "mu" = {
    #       hostname = "mu";
    #       user = "delta";
    #       identityFile = "~/.ssh/mu_key";
    #     }; 
    #     "osg" = {
    #       hostname = "100.75.164.10";
    #       user = "Delta";
    #     };
    #     "*" = {
    #       ForwardAgent = "no";
    #       AddKeysToAgent = "no";
    #       Compression = "no";
    #       ServerAliveInterval = 0;
    #       ServerAliveCountMax = 3;
    #       HashKnownHosts = "no";
    #       UserKnownHostsFile = "~/.ssh/known_hosts";
    #       ControlMaster = "no";
    #       ControlPath = "~/.ssh/master-%r@%n:%p";
    #       ControlPersist = "no";
    #     };
    #     # "mari" = {
    #     #   hostname = "mari-lab.duckdns.org";
    #     #   user = "test";
    #     #   port  = 2222;
    #     #   identityFile = "~/.ssh/mu_key";
    #     # };
    #     # "mari-chat" = {
    #     #   hostname = "mari-chat.duckdns.org";
    #     #   user = "test";
    #     #   port = 2221;
    #     #   identityFile = "~/.ssh/mari_test";
    #     #   identitiesOnly = true;
    #     # };
    #   };
    # };



    # Let home-manager manage itself
    home-manager.enable = true;
  };

}

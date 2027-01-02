# Home Manager Configuration

{ inputs, lib, config, pkgs, githubTokenPath, ... }:

let 
  vortix = inputs.vortix.packages.${pkgs.stdenv.hostPlatform.system}.default;
in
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

    activation = {
      setupGhAuth = config.lib.dag.entryAfter [ "writeBoundary" ] ''
        mkdir -p $HOME/.config/gh
        printf 'github.com:\n    user: delta-psi\n    oauth_token: %s\n    git_protocol: ssh\n' "$(cat ${githubTokenPath})" > $HOME/.config/gh/hosts.yml
        chmod 600 $HOME/.config/gh/hosts.yml
      '';
      vortixProfiles = config.lib.dag.entryAfter [ "writeBoundary" ] ''
        for name in proton-us proton-ca proton-jp proton-nl proton-no proton-pl; do
          f="/run/secrets/$name.conf"
          if [ ! -r "$f" ]; then
            echo "vortix: cannot read $f" >&2
          elif [ ! -e "$HOME/.config/vortix/profiles/$name.conf" ]; then
            run ${vortix}/bin/vortix import "$f"
          fi
        done
      '';
    };
  };
  
  xdg.configFile."vortix/config.toml".text = ''
    theme = "terminal"
  '';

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

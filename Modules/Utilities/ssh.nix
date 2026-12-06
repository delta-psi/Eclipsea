
{ ... }:

{
  programs = {
    ssh = {
      enable = true;
      enableDefaultConfig = false;
      settings = {
        "github.com" = {
          hostname = "github.com";
          user = "git";
          identityFile = "~/.ssh/github_ed25519";
          identitiesOnly = true;
        };
        "mu" = {
          hostname = "mu";
          user = "delta";
          identityFile = "~/.ssh/mu_key";
        }; 
        "osg" = {
          hostname = "100.75.164.10";
          user = "Delta";
        };
        "*" = {
          ForwardAgent = "no";
          AddKeysToAgent = "no";
          Compression = "no";
          ServerAliveInterval = 0;
          ServerAliveCountMax = 3;
          HashKnownHosts = "no";
          UserKnownHostsFile = "~/.ssh/known_hosts";
          ControlMaster = "no";
          ControlPath = "~/.ssh/master-%r@%n:%p";
          ControlPersist = "no";
        };
        # "mari" = {
        #   hostname = "mari-lab.duckdns.org";
        #   user = "test";
        #   port  = 2222;
        #   identityFile = "~/.ssh/mu_key";
        # };
        # "mari-chat" = {
        #   hostname = "mari-chat.duckdns.org";
        #   user = "test";
        #   port = 2221;
        #   identityFile = "~/.ssh/mari_test";
        #   identitiesOnly = true;
        # };
      };
    };
  };
}

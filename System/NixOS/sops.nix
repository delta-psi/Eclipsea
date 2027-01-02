
{ config, ... }:

let
  user = config.users.users.delta.name;
  ph = config.sops.placeholder;
  secret = { 
    # sopsFile = ./secrets/email.yaml; 
    owner = user; 
    mode = "0400"; 
  };
in
{
  sops = {
    defaultSopsFile = ../../secrets/secrets.yaml;
    age.keyFile = "${config.users.users.delta.home}/.config/sops/age/keys.txt";

    secrets = {
      github_token = {
        owner = "delta";
        mode = "0400";
      };
      "github_ed25519" = {
        owner = "delta";
        mode = "0400";
        path = "${config.users.users.delta.home}/.ssh/github_ed25519";
      };
      "mu_key" = {
        owner = "delta";
        mode = "0600";
        path = "${config.users.users.delta.home}/.ssh/mu_key";
      };
      "duckdns_token" = { };
      "gmail" = secret;
      "name" = secret;
      "email/gmailApp" = secret;
      # "email/gmail" = {
      #   owner = "delta";
      #   mode = "0400";
      # };
      "proton-us.conf" = {
        format = "binary";
        sopsFile = ../../secrets/proton-us.conf;
        owner = "delta";
      };
      "proton-ca.conf" = {
        format = "binary";
        sopsFile = ../../secrets/proton-ca.conf;
        owner = "delta";
      };
      "proton-jp.conf" = {
        format = "binary";
        sopsFile = ../../secrets/proton-jp.conf;
        owner = "delta";
      };
      "proton-nl.conf" = {
        format = "binary";
        sopsFile = ../../secrets/proton-nl.conf;
        owner = "delta";
      };
      "proton-no.conf" = {
        format = "binary";
        sopsFile = ../../secrets/proton-no.conf;
        owner = "delta";
      };
      "proton-pl.conf" = {
        format = "binary";
        sopsFile = ../../secrets/proton-pl.conf;
        owner = "delta";
      };
    };

    templates = {
      "himalaya.toml" = {
        owner = user;
        mode = "0400";
        content = ''
          display-name = "${ph."name"}"

          [accounts.gmail]
          default = true
          email = "${ph."gmail"}"
          imap.server = "imaps://imap.gmail.com:993"
          imap.sasl.plain.username = "${ph."gmail"}"
          imap.sasl.plain.password.command = ["cat", "${config.sops.secrets."email/gmailApp".path}"]
          smtp.server = "smtps://smtp.gmail.com:465"
          smtp.sasl.plain.username = "${ph."gmail"}"
          smtp.sasl.plain.password.command = ["cat", "${config.sops.secrets."email/gmailApp".path}"]
          mailbox.alias.sent = "[Gmail]/Sent Mail"
          mailbox.alias.drafts = "[Gmail]/Drafts"
          mailbox.alias.trash = "[Gmail]/Trash"
          mailbox.alias.archive = "[Gmail]/All Mail"
        '';
      };
    };
  };

}

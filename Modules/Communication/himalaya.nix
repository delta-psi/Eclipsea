
{ config, osConfig, pkgs, ... }:

# let 
#   user = config.users.users.${user}.name;
#   ph = config.sops.placeholder;
#   secret = {}
#
# in
{
  services.protonmail-bridge.enable = true;

  home.packages = [ pkgs.himalaya ];
  xdg.configFile."himalaya/config.toml".source = config.lib.file.mkOutOfStoreSymlink osConfig.sops.templates."himalaya.toml".path;

  # programs.himalaya = {
  #   enable = true;
  # };

  # accounts.email.accounts = {
  #   gmail = {
  #     primary = true;
  #     address = gmail;
  #     realName = "";
  #     himalaya = {
  #       imap.server = "imaps://imap.gmail.com:993";
  #       imap.sasl.plain.username = gmail;
  #       imap.sasl.plain.password.command = [ "cat" secret."email/gmail".path ];
  #       smtp.server = "smtps://smtp.gmail.com:465";
  #       smtp.sasl.plain.username = gmail;
  #       smtp.sasl.plain.password.command = [ "cat" secret."email/gmail".path ];
  #       mailbox.alias.sent = "[Gmail]/Sent Mail";
  #       mailbox.alias.drafts = "[Gmail]/Drafts";
  #       mailbox.alias.trash = "[Gmail]/Trash";
  #       mailbox.alias.archive = "[Gmail]/All Mail";
  #     };
  #   };
  # };
}

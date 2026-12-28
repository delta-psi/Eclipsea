
{
  systemd = {
    tmpfiles = {
      rules = let 
        user = "delta";
        iconPath = ../../Assets/avatar;
      in [
        "f+ /var/lib/AccountsService/users/${user}  0600 root root -  [User]\\nIcon=/var/lib/AccountsService/icons/${user}\\n"
        "L+ /var/lib/AccountsService/icons/${user}  -    -    -    -  ${iconPath}"
        "L+ /etc/resolv.conf - - - - /run/systemd/resolve/stub-resolv.conf"
      ];
    };
  };
}

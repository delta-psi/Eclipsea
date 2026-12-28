
{ machine, ... }:

{
  networking = {
    hostName = "${machine}";
    networkmanager = {
      enable = true;
      dns = "systemd-resolved";
    };
    firewall = {
      checkReversePath = "loose";
    };
  };
}

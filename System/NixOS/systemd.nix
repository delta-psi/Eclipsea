
{ pkgs, ... }:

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
    services = {
      tailscale-vpn-route = {
        description = "Route tailnet traffic to Tailscale ahead of the VPN";
        wantedBy = [ "multi-user.target" ];
        after = [ "tailscaled.service" "network.target" ];
        path = [ pkgs.iproute2 ];
        serviceConfig = {
          Type = "oneshot";
          RemainAfterExit = true;
        };
        script = ''
          ip rule del priority 2500 2>/dev/null || true
          ip rule add to 100.64.0.0/10 lookup 52 priority 2500
          ip -6 rule del priority 2500 2>/dev/null || true
          ip -6 rule add to fd7a:115c:a1e0::/48 lookup 52 priority 2500
        '';
        preStop = ''
          ip rule del priority 2500 || true
          ip -6 rule del priority 2500 || true
        '';
      };
    };
  };
}

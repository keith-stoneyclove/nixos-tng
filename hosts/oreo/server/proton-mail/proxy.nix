{ config, pkgs, ... }:

{
  # Ensure Tailscale is enabled
  services.tailscale.enable = true;

  # 1. IMAP Proxy (Tailscale IP:1143 -> 127.0.0.1:1143)
  systemd.sockets.proton-bridge-imap-proxy = {
    wantedBy = [ "sockets.target" ];
    socketConfig = {
      ListenStream = "100.117.210.69:1143";
      BindToDevice = "tailscale0";
      FreeBind = true;
    };
  };

  systemd.services.proton-bridge-imap-proxy = {
    requires = [ "proton-bridge-imap-proxy.socket" ];
    after = [ "proton-bridge-imap-proxy.socket" ];
    serviceConfig = {
      ExecStart = "${pkgs.systemd}/lib/systemd/systemd-socket-proxyd 127.0.0.1:1143";
      PrivateTmp = true;
    };
  };

  # 2. SMTP Proxy (Tailscale IP:1025 -> 127.0.0.1:1025)
  systemd.sockets.proton-bridge-smtp-proxy = {
    wantedBy = [ "sockets.target" ];
    socketConfig = {
      ListenStream = "100.117.210.69:1025";
      BindToDevice = "tailscale0";
      FreeBind = true;
    };
  };

  systemd.services.proton-bridge-smtp-proxy = {
    requires = [ "proton-bridge-smtp-proxy.socket" ];
    after = [ "proton-bridge-smtp-proxy.socket" ];
    serviceConfig = {
      ExecStart = "${pkgs.systemd}/lib/systemd/systemd-socket-proxyd 127.0.0.1:1025";
      PrivateTmp = true;
    };
  };

  # 3. Open ports ONLY on the Tailscale interface
  networking.firewall.interfaces."tailscale0".allowedTCPPorts = [
    1143
    1025
  ];
}

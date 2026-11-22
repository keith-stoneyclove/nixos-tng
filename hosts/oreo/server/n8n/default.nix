{ config, lib, pkgs, ... }:

{
  services.n8n = {
    enable = true;
  };

  services.nginx = {
    enable = true;
    virtualHosts = {
      "n8n.stoneyclove.net" = {
        forceSSL = true;
        enableACME = true;
        acmeRoot = null;
        locations."/" = {
          proxyPass = "http://localhost:5678";
          proxyWebsockets = true;
        };
      };
    };
  };
}

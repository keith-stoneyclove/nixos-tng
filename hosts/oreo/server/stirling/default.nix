{ config, lib, pkgs, ... }:

{

  services.stirling-pdf = {
    enable = true;
    package = pkgs.stirling-pdf;
    environment =  {
      SERVER_PORT = 8181;
    };
  };

  services.nginx = {
    enable = true;
    virtualHosts = {
      "pdf.stoneyclove.net" = {
        forceSSL = true;
        enableACME = true;
        acmeRoot = null;
        locations."/" = {
          proxyPass = "http://localhost:8181";
          proxyWebsockets = true;
          recommendedProxySettings = true;
        };
      };
    };
  };
}

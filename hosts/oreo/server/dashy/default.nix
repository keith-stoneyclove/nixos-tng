{ config, lib, pkgs, ... }:

{
#  services.nginx = {
#    virtualHosts = {
#      "dash.stoneyclove.net" = {
#        forceSSL = true;
#        enableACME = true;
#        acmeRoot = null;
#        locations."/" = {
#          proxyPass = "http://localhost:8082";
#          proxyWebsockets = true;
#        };
#      };
#    };
#  };

  services.dashy = {
    enable = true;
    virtualHost = {
      enableNginx = true;
      domain = "httsp://dash.stoneyclove.net";
    };
  };
}


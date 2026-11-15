{ config, lib, pkgs, ... }:

{

  project.name = "weather-star";
  # https://github.com/netbymatt/ws4kp
  services.ws4k.service = {
    image = "ghcr.io/netbymatt/ws4kp";
    ports = [ "8080:8080" ];
  };

#  services.ws4kchannel = {
#    service = {
#      image = "ghcr.io/rice9797/ws4channels:latest";
#      ports = [ "9798:9798" ];
#      restart = "unless-stopped";
#      environment = {
#        ZIP_CODE = 12603;
#        WS4KP_HOST = "localhost";
#        WS4KP_PORT = 8080;
#      };
#    };
#  };


#  services.nginx = {
#    enable = true;
#    virtualHosts = {
#      "ws4k.stoneyclove.net" = {
#        forceSSL = true;
#        enableACME = true;
#        acmeRoot = null;
#        locations."/" = {
#          proxyPass = "http://localhost:8080";
#          proxyWebsockets = true;
#        };
#      };
#    };
#  };
}

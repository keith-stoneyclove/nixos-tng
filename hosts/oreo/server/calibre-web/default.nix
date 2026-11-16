{ config, lib, pkgs, ... }:

{
  services.calibre-web = {
    enable = true;
    listen.port = 8189;
    options = {
      enableBookUploading = true;
    };
  };

  services.nginx = {
    enable = true;
    virtualHosts = {
      "calibre.stoneyclove.net" = {
        forceSSL = true;
        enableACME = true;
        acmeRoot = null;
        locations."/" = {
          proxyPass = "http://localhost:8189";
          proxyWebsockets = true;
        };
      };
    };
  };
}

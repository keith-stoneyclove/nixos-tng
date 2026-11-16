{ config, lib, pkgs, ... }:

{

  services.nginx = {
    virtualHosts = {
      "ntfy.stoneyclove.net" = {
        forceSSL = true;
        enableACME = true;
        acmeRoot = null;
        locations."/" = {
          proxyPass = "http://127.0.0.1:2586";
          proxyWebsockets = true;
        };
      };
    };
  };
}

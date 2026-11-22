{
  config,
  lib,
  pkgs,
  ...
}:

{
  services.nginx = {
    enable = true;

    recommendedGzipSettings = true;
    recommendedOptimisation = true;
    recommendedProxySettings = true;
    recommendedTlsSettings = true;

    logError = "stderr info";

    virtualHosts = {
      "stoneyclove.net" = {
        forceSSL = true;
        enableACME = true;
        acmeRoot = null;
        root = "/var/www/rtk.stoneyclove.net";
      };
    };
    virtualHosts = {
      "unifi.stoneyclove.net" = {
        forceSSL = true;
        enableACME = true;
        acmeRoot = null;
        locations."/" = {
          proxyPass = "https://192.168.1.1:11443/";
          proxyWebsockets = true;
        };
      };
    };
    virtualHosts = {
      "home.stoneyclove.net" = {
        forceSSL = true;
        enableACME = true;
        extraConfig = ''
          proxy_buffering off;
        '';
        acmeRoot = null;
        locations."/" = {
          proxyPass = "http://192.168.0.200";
          proxyWebsockets = true;
        };
      };
    };
    virtualHosts = {
      "mox.stoneyclove.net" = {
        forceSSL = true;
        enableACME = true;
        extraConfig = ''
          proxy_buffering off;
        '';
        acmeRoot = null;
        locations."/" = {
          proxyPass = "https://192.168.1.2:8006";
          proxyWebsockets = true;
        };
      };
     };
  };
}

{
  config,
  lib,
  pkgs,
  ...
}:

{

  imports = [
    #../users/989-acme.nix
    #../users/988-nginx.nix
    #../users/992-nextcloud.nix
    ./jellyfin.nix
    ./stirling.nix
    ./ntfy.nix
    ./calibre-web.nix
    #./next.nix
    ./mealie.nix
#    ./n8n.nix
    #./postgresql.nix
    #./weather-star.nix
    #./openvino.nix
#    ./frigate.nix
    ./dashy.nix
    ./ollama.nix
  ];

  age.secrets.cloudflareAPIToken = {
    file = ../../../secrets/cloudflareAPIToken.age;
    owner = "acme";
    group = "acme";
  };

  security.acme = {
    acceptTerms = true;
    defaults = {
      email = "drall.kj@gmail.com";
      dnsProvider = "cloudflare";
      environmentFile = config.age.secrets.cloudflareAPIToken.path;
      dnsPropagationCheck = true;
      # Comment this line out once testing is complete.
      #server = "https://acme-staging-v02.api.letsencrypt.org/directory";
    };
  };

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

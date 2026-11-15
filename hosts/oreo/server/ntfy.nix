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

  age.secrets.ntfyEnv = {
    file = ../../../secrets/ntfy/env.age;
  };

  services.ntfy-sh = {
    enable = true;
    environmentFile = config.age.secrets.ntfyEnv.path;
    settings.base-url = https://ntfy.stoneclove.net;
#    settings = {
#      enable-login = true;
#    };
  };
}

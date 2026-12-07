{ portNumber }:
{
  config,
  lib,
  pkgs,
  ...
}:

{
  services.nginx = {
    enable = true;
    virtualHosts = {
      "dav.stoneyclove.net" = {
        forceSSL = true;
        enableACME = true;
        acmeRoot = null;
        locations."/" = {
          proxyPass = "http://localhost:${portNumber}";
          proxyWebsockets = true;
          #extraConfig = ''
          #  proxy_set_header X-Script-Name /;
          #  proxy_pass_header Authorization;
          #'';
        };
      };
    };
  };
}

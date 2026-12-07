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
        locations."/" = {
          proxyPass = "http://localhost:${portNumber}";
          extraConfig = ''
            proxy_set_header X-Script-Name /;
            proxy_pass_header Authorization;
          '';
        };
      };
    };
  };
}

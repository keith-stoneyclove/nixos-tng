{
  config,
  lib,
  pkgs,
  ...
}:

{
  services.nginx.virtualHosts = {
    "vm.stoneyclove.net" = {
      forceSSL = true;
      enableACME = true;
      acmeRoot = null;
      locations."/" = {
        proxyPass = "https://localhost:48080";
        proxyWebsockets = true;
      };
    };
  };
}

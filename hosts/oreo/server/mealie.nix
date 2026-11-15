{ config, lib, pkgs, ... }:

{
#  environment.systemPackages = [ pkgs.mealie ];

  age.secrets.mealie_credentialsFile = {
    file = ../../../secrets/mealie/credentialsFile.age;
    owner = "mealie";
    group = "mealie";
  };

  environment.systemPackages = with pkgs; [
    percollate
  ];
    
  services.mealie = {
    enable = true;
    port = 9610;
    database.createLocally = true;
    credentialsFile = config.age.secrets.mealie_credentialsFile.path;
    settings = {
      ALLOW_SIGNUP = "true";
    };
  };

  services.nginx = {
    enable = true;
    virtualHosts = {
      "food.stoneyclove.net" = {
        forceSSL = true;
        enableACME = true;
        acmeRoot = null;
        locations."/" = {
          proxyPass = "http://localhost:9610";
          proxyWebsockets = true;
        };
      };
    };
  };
}

{ config, lib, pkgs, ... }:

{

  services.ollama = {
    enable = true;
    loadModels = [
      "gemma3"
    ];
    openFirewall = true;
    host = "127.0.0.1";
  };

#  programs.npm.enable = true;

  environment.systemPackages = [
    pkgs.openclaw
  ]; 

  nixpkgs.config.permittedInsecurePackages = [
    "openclaw-2026.5.7"
  ];


  services.nginx = {
    virtualHosts = {
      "ai.stoneyclove.net" = {
        forceSSL = true;
        enableACME = true;
        acmeRoot = null;
        locations."/" = {
          proxyPass = "http://127.0.0.1:11434";
          proxyWebsockets = true;
        };
      };
    };
  };

}

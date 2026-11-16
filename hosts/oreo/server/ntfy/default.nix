{ config, lib, pkgs, ... }:

{
  imports = [
    ./proxy.nix
  ];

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

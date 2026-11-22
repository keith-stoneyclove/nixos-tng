{
  inputs,
  config,
  lib,
  pkgs,
  ...
}:

let
  sopsFilePath = "${inputs.self}/hosts/oreo/secrets/secrets.yaml";
in

{
  imports = [
    ./proxy.nix
  ];

  sops.secrets = {
    "ntfy" = {
      sopsFile = sopsFilePath;
    };
  };

  #  age.secrets.ntfyEnv = {
  #file = ../../../secrets/ntfy/env.age;
  #};

  services.ntfy-sh = {
    enable = true;
    environmentFile = config.sops.secrets.ntfy.path;
    settings.base-url = "https://ntfy.stoneclove.net";
    #    settings = {
    #      enable-login = true;
    #    };
  };
}

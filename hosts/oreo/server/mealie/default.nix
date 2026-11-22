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
  #  environment.systemPackages = [ pkgs.mealie ];

  sops.secrets."mealie/credntials".sopsFilePath = sopsFilePath;

  #age.secrets.mealie_credentialsFile = {
  #  file = ../../../secrets/mealie/credentialsFile.age;
  #  owner = "mealie";
  #  group = "mealie";
  #}

  environment.systemPackages = with pkgs; [
    percollate
  ];

  services.mealie = {
    enable = true;
    port = 9610;
    database.createLocally = true;
    #credentialsFile = config.age.secrets.mealie_credentialsFile.path;
    credentialsFile = config.sops.secrets."mealie/credentials".path;
    settings = {
      ALLOW_SIGNUP = "true";
    };
  };
}

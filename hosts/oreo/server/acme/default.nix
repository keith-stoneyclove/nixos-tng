{
  inputs,
  config,
  lib,
  pkgs,
  ...
}:

let

  sopsFilePath = "${inputs.my-secrets}/secrets/oreo.yaml";

in
{
  sops.secrets = {
    "cloudflare/api_email" = {
      sopsFile = sopsFilePath;
      owner = "acme";
      group = "acme";
    };
    "cloudflare/environmentFile" = {
      sopsFile = sopsFilePath;
      owner = "acme";
      group = "acme";
    };
  };

  #age.secrets.cloudflareAPIToken = {
  #  file = ../../../secrets/cloudflareAPIToken.age;
  #  owner = "acme";
  #  group = "acme";
  #};

  security.acme = {
    acceptTerms = true;
    defaults = {
      #email = config.sops.secrets."cloudflare/api_email".path;
      email = "ssl@stoneyclove.net";
      dnsProvider = "cloudflare";
      environmentFile = config.sops.secrets."cloudflare/environmentFile".path;
      #dnsPropagationCheck = true;
      # Comment this line out once testing is complete.
      #server = "https://acme-staging-v02.api.letsencrypt.org/directory";
    };
  };
}

{
  config,
  lib,
  pkgs,
  ...
}:

{

  age.secrets.cloudflareAPIToken = {
    file = ../../../secrets/cloudflareAPIToken.age;
    owner = "acme";
    group = "acme";
  };

  security.acme = {
    acceptTerms = true;
    defaults = {
      email = "drall.kj@gmail.com";
      dnsProvider = "cloudflare";
      environmentFile = config.age.secrets.cloudflareAPIToken.path;
      dnsPropagationCheck = true;
      # Comment this line out once testing is complete.
      #server = "https://acme-staging-v02.api.letsencrypt.org/directory";
    };
  };
  };
}

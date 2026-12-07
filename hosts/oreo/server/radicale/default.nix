# Radicale, CardDAV

# To add a user to this, run nix-shell -p apacheHttpd --run htpasswd -nbB user 'password'"
# Add the output in to sops file.

{
  config,
  lib,
  pkgs,
  inputs,
  ...
}:

let

  portNumber = "8776";
  sopsFilePath = "${inputs.my-secrets}/secrets/oreo.yaml";

in

{
  imports = [
    (import ./proxy.nix { inherit portNumber; })
  ];

  sops.secrets."radicale/htpasswd_file" = {
    sopsFile = sopsFilePath;
    owner = "radicale";
    group = "radicale";
  };

  services.radicale = {
    enable = true;
    #node.listenPort = [ portNumber ]; # default
    settings = {
      server = {
        hosts = [ "127.0.0.1:${portNumber}" ];
      };
      auth = {
        type = "htpasswd";
        htpasswd_filename = config.sops.secrets."radicale/htpasswd_file".path;
        htpasswd_encryption = "bcrypt";
      };
      storage = {
        filesystem_folder = "/var/lib/radicale/collections";
      };
    };
  };
}

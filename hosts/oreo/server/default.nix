{
  config,
  lib,
  pkgs,
  ...
}:

{
  imports = [
    ./acme.nix
    ./nginx-rp.nix
    ./jellyfin
    ./mealie
    ./stirling
    ./ntfy
    #../users/989-acme.nix
    #../users/988-nginx.nix
    #../users/992-nextcloud.nix
    ./calibre-web.nix
    #./next.nix
#    ./n8n.nix
    #./postgresql.nix
    #./weather-star.nix
    #./openvino.nix
#    ./frigate.nix
    ./dashy.nix
    ./ollama.nix
  ];
}

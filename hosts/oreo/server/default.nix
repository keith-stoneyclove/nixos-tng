{
  config,
  lib,
  pkgs,
  ...
}:

{
  imports = [
    ./acme
    ./nginx
    #    ./calibre-web
    ./jellyfin
    ./mealie
    #    ./stirling
    ./ntfy
    #    ./n8n
    #    ./dashy
    #    ./ollama
    #    ./incus
    # ./next.nix
    # ./n8n
    # ./postgresql
    # ./weather-star.nix
    # ./openvino.nix
    # ./frigate.nix
  ];
}

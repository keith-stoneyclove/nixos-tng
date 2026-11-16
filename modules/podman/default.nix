{
  config,
  lib,
  pkgs,
  ...
}:

{

  # run compose2nix on docker compose files to convert
  # compose file to nix and import from the nix-compose
  # folder

  environment.systemPackages = with pkgs; [

    # Container Mangament
    ctop
    podman-tui

  ];
}

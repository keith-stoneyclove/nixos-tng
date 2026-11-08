{
  config,
  lib,
  pkgs,
  ...
}:

{

  virtualisation.podman = {
    enable = true;
    dockerCompat = true;
  };

  environment.systemPackages = [
    pkgs.distrobox
    pkgs.distrobox-tui
  ];

}

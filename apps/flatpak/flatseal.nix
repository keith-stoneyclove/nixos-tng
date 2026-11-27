# Flatseal
# Manage flatpak permissions
# This might go away I can do this with nix.

{ config, pkgs, ... }:

{
  services.flatpak = {
    packages = [
      {
        appId = "com.github.tchx84.Flatseal";
        origin = "flathub";
      }
    ];
  };
}

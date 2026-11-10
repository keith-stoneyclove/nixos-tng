
{ config, lib, pkgs, ... }:

let
  # Fixed the spelling of "services" and added the missing semi-colon
  kdeEnabled = config.services.desktopManager.plasma6.enable or false;
in
{
  # The "config =" block must be an attribute pair inside a parent set { }
  config = lib.mkIf kdeEnabled {
    environment.systemPackages = [
      pkgs.kdePackages.skanlite
    ];
  };
}

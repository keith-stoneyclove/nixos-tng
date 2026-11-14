{ config, pkgs, ... }:

{

  imports =
    [
#      ./x11.nix
#      ./printer.nix
#      ./scanner.nix
#      ./bluetooth.nix
    ];

  services.displayManager.cosmic-greeter.enable = true;
  services.desktopManager.cosmic.enable = true;

  services.system76-scheduler.enable = true;

}

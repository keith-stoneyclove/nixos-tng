{ config, pkgs, ... }:

{

  imports =
    [
      ./x11.nix
      ./printer.nix
      ./scanner.nix
      ./bluetooth.nix
    ];

  services.xserver.displayManager.gdm.enable = true;
  services.xserver.desktopManager.gnome.enable = true;

  environment.systemPackages = with pkgs; [
    gnome.gnome-software
  ];

}

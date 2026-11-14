{ config, pkgs, ... }:

{

  imports =
    [
#      ./x11.nix
#      ./printer.nix
#      ./scanner.nix
#      ./bluetooth.nix
    ];

  services.xserver.displayManager.lightdm.enable = true;
  services.xserver.desktopManager.budgie.enable = true;

#  services.cinnamon.apps.enable = true;

  environment.systemPackages = with pkgs; [
    gtop
    libgtop
    tilda
    guake
    mate.mate-system-monitor
#    latte-dock
  ];

}

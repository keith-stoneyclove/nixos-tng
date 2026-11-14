{ config, pkgs, ... }:

{

  imports =
    [
 #     ./x11.nix
 #     ./printer.nix
 #     ./scanner.nix
 #     ./bluetooth.nix
    ];

#  services.xserver.displayManager.lightdm.enable = true;
  services.xserver.desktopManager.mate.enable = true;

#  services.cinnamon.apps.enable = true;

  environment.systemPackages = with pkgs; [
    gtop
    libgtop
    tilda
    mate.mate-system-monitor
  ];

  xdg.portal.enable = true;
  xdg.portal.extraPortals = [ pkgs.xdg-desktop-portal-gtk ];

}

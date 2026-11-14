{ config, pkgs, ... }:

{

  services.xserver.displayManager.lightdm.enable = true;
  services.xserver.desktopManager.deepin.enable = true;

#  services.cinnamon.apps.enable = true;

  environment.systemPackages = with pkgs; [
    gtop
    libgtop
    tilda
    guake
    mate.mate-system-monitor
  ];

}

{ config, pkgs, libs, ... }:

{

  imports = [
#    ./x11.nix
#    ./printer.nix
#    ./scanner.nix
#    ./bluetooth.nix
  ];

  services.xserver.displayManager.sddm.enable = true;
  services.xserver.desktopManager.lxqt.enable = true;

  environment.systemPackages = with pkgs; [
     libsForQt5.yakuake
     libsForQt5.discover
     libsForQt5.plasma-browser-integration
     libsForQt5.kdeconnect-kde
     partition-manager
     krusader
  ];
 
  programs.kdeconnect.enable = true;

  programs.firefox.nativeMessagingHosts.packages = [ pkgs.plasma5Packages.plasma-browser-integration ];

  # Make Firefox use the KDE file picker.
  # Preferences source: https://wiki.archlinux.org/title/firefox#KDE_integration

  programs.firefox = {
    preferences = {
      "widget.use-xdg-desktop-portal.file-picker" = 1;
    };
  };

  environment.sessionVariables = {
    MOZ_USE_XINPUT2 = "1";
  };

}

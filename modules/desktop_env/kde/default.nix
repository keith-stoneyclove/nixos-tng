{
  config,
  pkgs,
  libs,
  ...
}:

{

  imports = [
    #    ./x11.nix
    #    ./printer.nix
    #    ./scanner.nix
    ./plasma_apps.nix
    ./qt_pkgs.nix
    ../bluetooth.nix
  ];

  # Enable the X11 windowing system.
  services.xserver.enable = true;

  # Enable the KDE Desktop Environment
  services.displayManager.plasma-login-manager.enable = true;
  services.desktopManager.plasma6.enable = true;

  programs.kdeconnect.enable = true;

  #  programs.firefox.nativeMessagingHosts.packages = [ pkgs.plasma6Packages.plasma-browser-integration ];

  programs.firefox = {
    preferences = {
      "widget.use-xdg-desktop-portal.file-picker" = 1;
    };
  };

  environment.sessionVariables = {
    MOZ_USE_XINPUT2 = "1";
  };

}

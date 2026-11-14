{ config, pkgs, ... }:

{

  imports =
    [

      ./x11.nix
      ./printer.nix
      ./scanner.nix
      ./bluetooth.nix
      ./gtk_pkgs.nix

    ];

  # Enable your selected desktop and display manager 

  services.xserver = {
    enable = true;
    desktopManager = {
      xterm.enable = false;
      xfce.enable = true;
    };
    windowManager.bspwm.enable = true;

    displayManager = {
      defaultSession = "xfce";
      lightdm.enable = true;
    };
  };

  # Enable the picom compositor for XFCE.
  services.picom.enable = true;

  #
  xdg.portal.enable = true;
  xdg.portal.extraPortals = [
    pkgs.xdg-desktop-portal-gtk
  ];
  
  # Install desktop specfic software or plugins

  environment.systemPackages = with pkgs; [
#    picom-jonaburg
    xfce.xfce4-whiskermenu-plugin
    xfce.xfce4-volumed-pulse
    xfce.xfce4-pulseaudio-plugin
    pavucontrol
    xfce.xfce4-screenshooter
    xfce.xfce4-power-manager
    xfce.xfce4-weather-plugin
    xfce.xfce4-panel-profiles
    xfce.xfce4-session
    xfce.thunar-archive-plugin
    mate.engrampa
    xfce.gigolo
    xfce.catfish
    xfce.xfdesktop
    xfce.orage
    xfce.catfish
    xfce.xfwm4-themes
    xfce.xfce4-icon-theme
    xfce.xfce4-systemload-plugin
    xfce.xfce4-screenshooter
    xfce.xfce4-clipman-plugin
    xfce.thunar-dropbox-plugin
    # bluez
    blueman
    evince
  ];
  

  # Picom configuration 

  services.picom = {
    backend = "egl";
    menuOpacity = 0.95;
    inactiveOpacity = 0.95;
    fade = true;
    fadeDelta = 10;
    settings = {
      blur = { method = "gaussian";
      size = 5;
      deviation = 1.0;
      };
    };
  };

}

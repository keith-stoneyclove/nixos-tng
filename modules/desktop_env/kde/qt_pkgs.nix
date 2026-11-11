{ config, pkgs, libs, ... }:

{
  environment.systemPackages = with pkgs; [

     audacious
     kdePackages.falkon
     libreoffice-qt6

     kdiff3

     # Hardware/System Utilities
     hardinfo2
     wayland-utils
     wl-clipboard

     # Used for Kate to Index files
     ctags
     dbus

     protonmail-bridge-gui
     ktailctl

  ];

}

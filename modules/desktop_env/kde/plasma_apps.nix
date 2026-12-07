{
  config,
  pkgs,
  libs,
  ...
}:

{

  imports = [
  ];

  environment.systemPackages = with pkgs.kdePackages; [
    # KDE Utilities
    discover
    kcharselect
    kcolorchooser
    kolourpaint
    ksystemlog
    sddm-kcm
    kleopatra
    kdenetwork-filesharing
    filelight
    sweeper
    kimagemapeditor
    kmahjongg
    #kommit

    partitionmanager
    plasma-browser-integration
    kdeconnect-kde
    kate
    keysmith
    ktorrent
    kdenlive
    okular
    kdenetwork-filesharing
    yakuake
    bluedevil
    bluez-qt

    kontact
    kmail-account-wizard
    kmail
    kaddressbook
    kdepim-addons

    krdp

  ];

  programs.kdeconnect.enable = true;

}

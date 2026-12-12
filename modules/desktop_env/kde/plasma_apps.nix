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

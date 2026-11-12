{ config, lib, pkgs, ...}:

{
  environment.systemPackages = with pkgs; [
    # Spell Checker - might be moved elsewhere if I
    # get fancy
    hunspell
    hunspellDicts.en_US

    # Libre Office for Qt
    # Build some logic to pick the gtk version
    libreoffice-qt6
  ];
}

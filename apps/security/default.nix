{ config, lib, pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    pcsclite
    gnupg
    kdePackages.kleopatra
    opensc
  ];

  services.pcscd.enable = true;
}

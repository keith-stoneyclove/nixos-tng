{
  config,
  lib,
  pkgs,
  ...
}:

{
  environment.systemPackages = with pkgs; [
    sops
    age
    pcsclite
    gnupg
    kdePackages.kleopatra
    opensc
  ];

  services.udev.packages = [ pkgs.yubikey-personalization ];
}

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
}

{
  config,
  lib,
  pkgs,
  ...
}:

{
  # Required for YubiKey PIV communication
  services.pcscd.enable = true;

  environment.systemPackages = with pkgs; [
    sops
    age
    age-plugin-yubikey
    pcsclite
    gnupg
    kdePackages.kleopatra
    opensc
  ];
}

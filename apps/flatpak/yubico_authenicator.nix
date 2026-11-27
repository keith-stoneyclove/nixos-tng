# Yubico Authenticator
# Manage your yubikeys.

{ config, pkgs, ... }:

{
  services.flatpak = {
    enable = true;
    packages = [
      {
        appId = "com.yubico.yubioath";
        origin = "flathub";
      }
    ];
  };

  # Required for YubiKey PIV communications
  services.pcscd.enable = true;

  environment.systemPackages = with pkgs; [
    age-plugin-yubikey
  ];
}

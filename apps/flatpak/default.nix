{ config, pkgs, ... }:

{
  services.flatpak.enable = true;

  services.flatpak.packages = [
    { appId = "com.github.tchx84.Flatseal"; origin = "flathub"; }
    { appId = "com.yubico.yubioath"; origin = "flathub"; }
  ];
}

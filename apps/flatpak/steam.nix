{ config, pkgs, ... }:

{
  services.flatpak = {
    enable = true;
    packages = [
      {
        appId = "com.valvesoftware.Steam";
        origin = "flathub";
      }
    ];
  };
}

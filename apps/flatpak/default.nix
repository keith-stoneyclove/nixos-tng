{ config, pkgs, ... }:

{
  services.flatpak = {
    enable = true;
    packages = [
      {
        appId = "com.github.tchx84.Flatseal";
        origin = "flathub";
      }
      {
        appId = "com.yubico.yubioath";
        origin = "flathub";
      }
      {
        appId = "org.musacad.MusaCAD";
        origin = "flathub";
      }
    ];

    overrides = {
      "org.musacad.MusaCAD" = {
        Context = {
          # Equivalent to: --talk-name=org.freedesktop.Flatpak
          talk-names = [ "org.freedesktop.Flatpak" ];
        };
      };
    };
  };

  # This is needed by MusaCAD to convert DWGs.
  environment.systemPackages = with pkgs; [
    #    odafileconverter
    libredwg
  ];
}

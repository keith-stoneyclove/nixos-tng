# MusaCAD, 2d Basic CAD packages
# Very Experimental

{ config, pkgs, ... }:

{
  services.flatpak = {
    enable = true;
    packages = [
      {
        appId = "org.musacad.MusaCAD";
        origin = "flathub";
      }
    ];

    # This needed sorting out, it isn't working.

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

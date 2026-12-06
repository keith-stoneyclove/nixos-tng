{ config, pkgs, ... }:

{
  services.syncthing = {
    enable = true;
    overrideDevices = true;
    overrideFolders = true;

    settings = {
      devices = {
        "skookum2".id = "IFJ2QAM-PJCKZP5-IV6GHEG-JVRRONK-RFALME7-DKNGQ3Q-L6VWK4H-RR7JZA5";
        "skookum10a".id = "UZ3UZS6-26FUB4K-EFD42DF-ZBAL7BS-EY7J6UY-6QKZTBZ-UUHBE7V-3QVE6AP";
      };
    };
  };
}

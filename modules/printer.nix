{
  config,
  lib,
  pkgs,
  ...
}:

{
  services.avahi = {
    enable = true;
    nssmdns4 = true;
    openFirewall = true;
  };

  # Enable CUPS to print documents.
  services.printing = {
    enable = true;
    cups-pdf.enable = true;
  };

  users.users.keith.extraGroups = [ "lp" ];
}

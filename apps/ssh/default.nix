{
  config,
  lib,
  pkgs,
  ...
}:

let

  hasKDE = config.services.desktopManager.plasma6.enable;

in

{
  services.openssh = {
    enable = true;
    allowSFTP = true;
    settings = {
      #PasswordAuthentication = false;
      PermitRootLogin = "no";
    };
  };

  programs.ssh = lib.mkIf hasKDE {
    askPassword = "${pkgs.kdePackages.ksshaskpass}/bin/ksshaskpass";
    enableAskPassword = true;
  };
}

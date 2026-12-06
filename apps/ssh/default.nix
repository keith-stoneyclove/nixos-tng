{
  config,
  lib,
  pkgs,
  ...
}:

{
  services.openssh = {
    enable = true;
    allowSFTP = true;
    settings = {
      #PasswordAuthentication = false;
      PermitRootLogin = "no";
    };
  };

  programs.ssh = {
    askPassword = "${pkgs.kdePackages.ksshaskpass}/bin/ksshaskpass";
    enableAskPassword = true;
  };

}

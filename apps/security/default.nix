{
  config,
  lib,
  pkgs,
  ...
}:

{
  environment.systemPackages = with pkgs; [
    sops
    age
    pcsclite
    gnupg
    # Do I really need this? Move to GUI Apps
    #kdePackages.kleopatra
    opensc
  ];

  services.udev.packages = [ pkgs.yubikey-personalization ];

  # edits /etc/sudoers
  # Allows the users ssh agent to pass env vars
  # to the root user.
  security.sudo.extraConfig = ''
    Defaults env_keep += "SSH_AUTH_SOCK"
  '';
}

{ config, pkgs, ...}:

{
  imports = [
    ./shell.nix
    ./ssh-keys.nix
    ./packages.nix
  ];
#
#  age.secrets.keith_password = {
#    file = ../../secrets/users/keith.password.age;
#  };

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.keith = {
    isNormalUser = true;
    description = "Keith R Johnson";
    hashedPassword = "$y$j9T$sTtCPRjSSdeA0FLW6SkXC1$Q7qaIoSn0RtUTyv8IJaCepUc.hDZQSenvjFwSx51.x8";

#    hashedPasswordFile = config.age.secrets.keith_password.path;
    extraGroups = [ "networkmanager" "video" "wheel" "tty" "dialout" "kvm" "scanner" "jellyfin" "deluge" "input" "libvirtd" "incus-admin" ];
  };
  

}

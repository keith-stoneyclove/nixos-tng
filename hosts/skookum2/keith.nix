{ config, pkgs, ...}:

{ 

#  age.secrets.keith_password = {
#    file = ../../secrets/users/keith.password.age;
#  };

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.keith = {
    isNormalUser = true;
    description = "Keith R Johnson";
    hashedPassword = "$y$j9T$sTtCPRjSSdeA0FLW6SkXC1$Q7qaIoSn0RtUTyv8IJaCepUc.hDZQSenvjFwSx51.x8";
    #hashedPasswordFile = config.age.secrets.keith_password.path;
    extraGroups = [ "networkmanager" "video" "wheel" "tty" "dialout" "kvm" "scanner" "jellyfin" "deluge" "input" "libvirtd" "incus-admin" ];
    #shell = pkgs.fish;
    
    openssh.authorizedKeys.keys = [
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIBgrUSgmSzR16n30idgEL5nxng+k+IJMcpHMz6CFGfms keith@skookum"
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIOeVAF7lvc1ylbhvCapcM+QruQpOLZUl1B+0TXzneT2D keith@oreo"
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAICv+8IR6TyNIZosH//1q9ut5KcqFhgm/UvyapWWCrTYZ keith@barkley"
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIOljZCwwI0Ko4UPxCuCKD+HslagMxxejXjETD0XyVBzj keith@loki"
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIE1oLXVqFPAwAjgkKIejCY06wTA69X/vOOtjxwL8X7cf keith@skookum2"
      "sk-ssh-ed25519@openssh.com AAAAGnNrLXNzaC1lZDI1NTE5QG9wZW5zc2guY29tAAAAII6o/EnlETnMq+t+wIsEm5iKdRyxmkOjFUoAYLx6N1YbAAAADXNzaDpwcmltZS1zc2g= keith@stoneyclove.net" # prim yubikey skookum2
      "sk-ssh-ed25519@openssh.com AAAAGnNrLXNzaC1lZDI1NTE5QG9wZW5zc2guY29tAAAAII6s46Kiz4IrtNF4c1/1jkOHMbwwY3lEsth4bL+Tyt7yAAAADnNzaDpiYWNrdXAtc3No keith@stoneyclove.net" # backup yubikey skookum2

    ];
    
  };
  

}

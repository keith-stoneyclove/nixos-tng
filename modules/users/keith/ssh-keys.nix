{ config, pkgs, ...}:

{
  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.keith = {
    openssh.authorizedKeys.keys = [
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIBgrUSgmSzR16n30idgEL5nxng+k+IJMcpHMz6CFGfms keith@skookum"
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIOeVAF7lvc1ylbhvCapcM+QruQpOLZUl1B+0TXzneT2D keith@oreo"
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAICv+8IR6TyNIZosH//1q9ut5KcqFhgm/UvyapWWCrTYZ keith@barkley"
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIOljZCwwI0Ko4UPxCuCKD+HslagMxxejXjETD0XyVBzj keith@loki"
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIE1oLXVqFPAwAjgkKIejCY06wTA69X/vOOtjxwL8X7cf keith@skookum2"
      #"ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAILuTdyM9jAcM2R7S8F2hULhr2JnYhfmULyGu8HWESalY keith@tony"
      "sk-ssh-ed25519@openssh.com AAAAGnNrLXNzaC1lZDI1NTE5QG9wZW5zc2guY29tAAAAII6o/EnlETnMq+t+wIsEm5iKdRyxmkOjFUoAYLx6N1YbAAAADXNzaDpwcmltZS1zc2g= keith@stoneyclove.net" # prim yubikey skookum2
      "sk-ssh-ed25519@openssh.com AAAAGnNrLXNzaC1lZDI1NTE5QG9wZW5zc2guY29tAAAAII6s46Kiz4IrtNF4c1/1jkOHMbwwY3lEsth4bL+Tyt7yAAAADnNzaDpiYWNrdXAtc3No keith@stoneyclove.net" # backup yubikey skookum2
    ];
    
  };
  

}

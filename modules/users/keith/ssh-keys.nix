{ config, pkgs, ... }:

{
  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.keith = {
    openssh.authorizedKeys.keys = [
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIBgrUSgmSzR16n30idgEL5nxng+k+IJMcpHMz6CFGfms keith@skookum"
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIOeVAF7lvc1ylbhvCapcM+QruQpOLZUl1B+0TXzneT2D keith@oreo"
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAICv+8IR6TyNIZosH//1q9ut5KcqFhgm/UvyapWWCrTYZ keith@barkley"
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIOljZCwwI0Ko4UPxCuCKD+HslagMxxejXjETD0XyVBzj keith@loki"
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIE1oLXVqFPAwAjgkKIejCY06wTA69X/vOOtjxwL8X7cf keith@skookum2"
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIOpZChqiHt3fVcgGZEmZuOFOzi6/FDBfscT6fIO+J99l keith@hollowknight"

    ];

  };

}

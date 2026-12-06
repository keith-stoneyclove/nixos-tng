{ config, pkgs, ... }:

{

  # ⚠ Do not change this!
  home.stateVersion = "26.05";

  imports = [
    ./git.nix
    ./ssh.nix
    # This isn't working
    #    ./vim.nix
    ./syncthing.nix
  ];

}

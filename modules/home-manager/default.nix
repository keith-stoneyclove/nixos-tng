{ config, pkgs, ... }:

{
  

  # ⚠️ Do not change this!
  home.stateVersion = "26.05";

  imports =
    [
      ./keith
    ];

}

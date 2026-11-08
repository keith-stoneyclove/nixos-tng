{ config, lib, pkgs, ... }:

{
  virtualisation.virtualbox = {
    host = {
      enable = true;
      enableExensionPack = true; 
    };
    guest = {
      enable = true;
      dragAndDrop = true;
      vboxsf = true;
    };
  };
}

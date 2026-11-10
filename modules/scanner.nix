{ config, lib, pkgs, ... }:

{
  imports = [
    ./skanlite-auto.nix
  ];


  hardware.sane = {
    enable = true;
    brscan5 = {
      enable = true;
      netDevices = {
        livingRoom = {
           model = "DCP-L2540DW";
#           ip = "192.168.1.10";
           nodename = "BrotherPrinter";
        }; 
      };
    };
  };    

}

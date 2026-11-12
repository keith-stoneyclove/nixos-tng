{ config, lib, pkgs, ...}:

{
  environment.systemPackages = with pkgs; [
    steam
    discord
    _86box-with-roms
    #minetest
    forge-mtg
  ];
}

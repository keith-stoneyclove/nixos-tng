{ config, lib, pkgs, ... }:

{

  environment.systemPackages = with pkgs; [
    minetestserver
    minetest-mapserver
  ];

  services.minetest-server = {
    enable = true;
    configPath = /var/lib/minetest/.minetest/minetest.conf;
  };

    
}

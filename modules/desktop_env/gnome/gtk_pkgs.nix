{ config, pkgs, libs, ... }:

{
  environment.systemPackages = with pkgs; [

    libreoffice

  ];

}

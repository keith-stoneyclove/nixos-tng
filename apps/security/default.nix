{ config, lib, pkgs, ... }:

{
  environment.systemPackages = [
    pkgs.pcsclite
  ];

  services.pcscd.enable = true;
}

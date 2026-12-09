{
  config,
  lib,
  pkgs,
  ...
}:

{
  environment.systemPackages = with pkgs; [
    syncthing
    #     syncthingtray
    dropbox
    megasync
    restique
    backintime-common
    backintime
  ];
}

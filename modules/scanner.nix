{
  config,
  lib,
  pkgs,
  ...
}:

{
  imports = [
    ./skanlite-auto.nix
  ];

  hardware.sane = {
    enable = true;
    extraBackends = [ pkgs.sane-airscan ];
    brscan4 = {
      enable = true;
      netDevices = {
        livingRoom = {
          model = "DCP-L2540DW";
          ip = "192.168.1.10";
        };
      };
    };
  };

  users.users.keith.extraGroups = [ "scanner" ];
}

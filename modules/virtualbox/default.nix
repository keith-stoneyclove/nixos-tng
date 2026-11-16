{
  config,
  lib,
  pkgs,
  ...
}:

{

  boot.blacklistedKernelModules = [
    "kvm"
    "kvm-intel"
  ];

  virtualisation.virtualbox = {
    host = {
      enable = true;
      enableExtensionPack = true;
      enableWebService = true;
    };
    guest = {
      enable = true;
      dragAndDrop = true;
      clipboard = true;
      vboxsf = true;
    };
  };

  users.extraGroups.vboxusers.members = [ "keith" ];

}

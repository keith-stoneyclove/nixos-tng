{
  config,
  lib,
  pkgs,
  ...
}:

let

  portNumber = 8776;

in

{
  imports = [
   (import ./proxy.nix { inherit portNumber; })
  ];

  services.radicale = {
    enable = true;
    node.listenPort = ${portNumber}; # default

  };

}

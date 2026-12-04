# Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).

{
  config,
  pkgs,
  inputs,
  ...
}:

{
  imports = [
    # Include the results of the hardware scan.
    ./hardware-configuration.nix

    "${inputs.self}/modules/locale.nix"
    "${inputs.self}/modules/scanner.nix"
    "${inputs.self}/modules/printer.nix"
    "${inputs.self}/modules/optimizer"

    "${inputs.self}/modules/users/keith"

    "${inputs.self}/apps/security"
    "${inputs.self}/apps/ssh"
    "${inputs.self}/apps/fish"
    "${inputs.self}/apps/flakes-enable"
    "${inputs.self}/apps/tailscale"
    "${inputs.self}/apps/tree"
    "${inputs.self}/apps/vim"
    "${inputs.self}/apps/git"
    "${inputs.self}/apps/zip"

    #    ../../modules/graphics/intel.nix

    ./server
#    ./restic.nix
    #    ../../modules/incus.nix

    #    ../../modules/smart.nix
    #./pkgs/podman.nix
    #./server_pkgs/restic.nix
    #./server_pkgs/minetest.nix
  ];

  networking.hostName = "oreo"; # Define your hostname.

  # This machine needs to use Bridged Networking
  # via Systemd, to allow incus to work correctly.
  # This line must be commmented out and network
  # settings are moved to Incus module.
  ## Enable networking
  # networking.networkmanager.enable = true;

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  # Bootloader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # Some programs need SUID wrappers, can be configured further or are
  # started in user sessions.
  # programs.mtr.enable = true;
  # programs.gnupg.agent = {
  #   enable = true;
  #   enableSSHSupport = true;
  # };

  # Open ports in the firewall.
  #networking.firewall.allowedTCPPorts = [ 80 443 8096 3478 8088 9798 ];
  #networking.firewall.allowedUDPPorts = [ 80 443 8096 3478 8088 9798 ];
  # Or disable the firewall altogether.
  networking.firewall.enable = false;

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It‘s perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "25.11"; # Did you read the comment?

}

{
  inputs,
  config,
  pkgs,
  lib,
  ...
}:

let
  hasDesktopEnv = lib.any (de: de.enable or false) (lib.attrValues config.services.desktopManager);
in

{
  imports = [
    ./shell.nix
    ./ssh-keys.nix
    ./packages.nix
  ];

  users.mutableUsers = false;

  sops.secrets."keith/hash_pw" = {
    sopsFile = "${inputs.my-secrets}/secrets/users.yaml";
    neededForUsers = true;
  };

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.keith = {
    isNormalUser = true;
    description = "Keith R Johnson";
    hashedPasswordFile = config.sops.secrets."keith/hash_pw".path;
    extraGroups = [
      "networkmanager"
      "video"
      "wheel"
      "tty"
      "dialout"
      "kvm"
      "jellyfin"
      "deluge"
      # might want to replace this
      "input"
      "libvirtd"
      "incus-admin"
    ];

    packages =
      with pkgs;
      [
      ]
      ++ lib.optionals hasDesktopEnv [
        #protonmail-bridge-gui
        kdePackages.falkon
        kdiff3
        kdePackages.kleopatra
        kdePackages.ktorrent

        # Used for Kate to index files.
        ctags
        dbus

        galculator
      ];

  };

}

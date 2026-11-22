{
  inputs,
  config,
  pkgs,
  ...
}:

{
  imports = [
    ./shell.nix
    ./ssh-keys.nix
    ./packages.nix
  ];

  users.mutableUsers = false;

  sops.secrets."keith/hash_pw" = {
    sopsFile = "${inputs.self}/modules/users/secrets/secrets.yaml";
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
  };

}

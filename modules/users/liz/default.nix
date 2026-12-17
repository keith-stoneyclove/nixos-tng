{
  inputs,
  config,
  pkgs,
  ...
}:

{

  sops.secrets."liz/hash_pw" = {
    sopsFile = "${inputs.my-secrets}/secrets/users.yaml";
    neededForUsers = true;
  };

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.liz = {
    isNormalUser = true;
    description = "Liz Johnson";
    hashedPasswordFile = config.sops.secrets."liz/hash_pw".path;
    extraGroups = [
      "networkmanager"
      "video"
      "wheel"
    ];

    #    openssh.authorizedKeys.keys = [
    #    ];

    packages = with pkgs; [
      zoom-us
      discord
      google-chrome
      kdePackages.kcalc
    ];
  };

}

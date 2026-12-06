{
  config,
  lib,
  pkgs,
  osConfig ? null,
  ...
}:

{
  programs.ssh = {
    enable = true;
    enableDefaultConfig = false;

    settings = {

      "*" = {
        IdentityFile = [
          "~/.ssh/id_ed25519"
        ];
        ForwardAgent = false;
        AddKeysToAgent = "no";
        IdentitiesOnly = "yes";
        HashKnownHosts = false;
      };

      "github.com" = {
        HostName = "github.com";
        User = "git";
        IdentityFile = [
          "~/.ssh/id_ed25519"
        ];
        IdentitiesOnly = "yes";
      };

      "oreo" = {
        HostName = "oreo";
        User = "keith";
        ForwardAgent = true;
        AddKeysToAgent = true;
      };
    };
  };
}

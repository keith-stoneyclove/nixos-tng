{
  config,
  lib,
  pkgs,
  osConfig ? { },
  ...
}:

let
  # Safely reads the NixOS hostname (falls back to empty string if standalone)
  hostName = osConfig.networking.hostName or "";
  isSpecialHost = hostName == "skookum2";
in
{
  services.ssh-agent.enable = true;

  programs.ssh = {
    enable = true;
    enableDefaultConfig = false;

    settings = lib.mkMerge [
      # 1. Settings ONLY for the specific hostname
      (lib.mkIf isSpecialHost {
        "*" = {
          IdentityFile = [
            "~/.ssh/id_ed25519_sk_prime-ssh"
            "~/.ssh/id_ed25519_sk_backup-ssh"
          ];
          ForwardAgent = false;
          AddKeysToAgent = "no";
          #IdentitiesOnly = "yes";
          HashKnownHosts = false;
        };

        "github.com" = {
          HostName = "github.com";
          User = "git";
          IdentityFile = [
            "~/.ssh/id_ed25519_sk_prime-ssh"
          ];
          IdentitiesOnly = "yes";
        };

        "oreo" = {
          HostName = "oreo";
          User = "keith";
          ForwardAgent = true;
          AddKeysToAgent = true;
        };
      })

      # 2. Short list of settings for ALL OTHER hosts
      (lib.mkIf (!isSpecialHost) {
        "*" = {
          ForwardAgent = false;
          AddKeysToAgent = "no";
          HashKnownHosts = false;
        };
      })
    ];
  };

  # Only run the YubiKey check on the special host
  home.activation = lib.mkIf isSpecialHost {
    checkYubikeyKeys = config.lib.dag.entryAfter [ "writeBoundary" ] ''
      SSH_DIR="$HOME/.ssh"
      mkdir -p "$SSH_DIR"

      if [ ! -f "$SSH_DIR/id_ed25519_yubikey_main" ]; then
        echo -e "\n\033[1;33m⚠️ [YubiKey Provisioning Warning]\033[0m"
        echo "Hardware key pointer 'id_ed25519_sk_prime-ssh' was not found in $SSH_DIR."
        echo "To pull your keys onto this machine, plug in your main YubiKey and run:"
        echo "  ssh-keygen -K"
        echo "Then rename the generated files to match your Nix configuration file naming."
      fi
    '';
  };
}

{ config, pkgs, ... }:

{

  programs.ssh = {
    enable = true;

    # The modern, future-proof configuration format
    settings = {
      "*" = {
        # Raw SSH options are declared as they appear in a regular config file
        IdentityFile = [
          "~/.ssh/id_ed25519_sk_prime-ssh"
          "~/.ssh/id_ed25519_sk_backup-ssh"
        ];
        IdentitiesOnly = "yes";
        AddKeysToAgent = "yes";
      };
      #      "oreo" = {
      #        IdentityFile = [
      #          "~/.ssh/id_ed25519"
      #        ];
      #        IdentitiesOnly = "yes";
      #        AddKeysToAgent = "yes";
      #      };

      "github.com" = {
        HostName = "github.com";
        User = "git";
        IdentityFile = [
          "~/.ssh/id_ed25519_sk_prime-ssh"
        ];
        IdentitiesOnly = "yes";
      };
    };
  };

  home.activation = {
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

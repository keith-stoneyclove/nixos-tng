{ config, pkgs, ... }:

{
  # Set this to the version of Home Manager you initially installed (e.g., "23.11", "24.05", "24.11", or "25.05")
  home.stateVersion = "26.05";

  programs.ssh = {
    enable = true;

    # The modern, future-proof configuration format
    settings = {
      "*" = {
        # Raw SSH options are declared as they appear in a regular config file
        IdentityFile = [
          "~/.ssh/id_ed25519_yubikey_main"
          "~/.ssh/id_ed25519_yubikey_backup"
        ];
        IdentitiesOnly = "yes";
        AddKeysToAgent = "yes";
      };

      "github.com" = {
        HostName = "github.com";
        User = "git";
        IdentityFile = [
          "~/.ssh/id_ed25519_yubikey_main"
          "~/.ssh/id_ed25519_yubikey_backup"
        ];
        IdentitiesOnly = "yes";
      };
    };
  };

  home.activation = {
    checkYubikeyKeys = config.lib.dag.entryAfter ["writeBoundary"] ''
      SSH_DIR="$HOME/.ssh"
      mkdir -p "$SSH_DIR"
      
      if [ ! -f "$SSH_DIR/id_ed25519_yubikey_main" ]; then
        echo -e "\n\033[1;33m⚠️ [YubiKey Provisioning Warning]\033[0m"
        echo "Hardware key pointer 'id_ed25519_yubikey_main' was not found in $SSH_DIR."
        echo "To pull your keys onto this machine, plug in your main YubiKey and run:"
        echo "  ssh-keygen -K"
        echo "Then rename the generated files to match your Nix configuration file naming."
      fi
    '';
  };

    programs.git = {
    enable = true;
    
    # Replace these with your actual details
    userName = "keith";
    userEmail = "keith@stoneyclove.net"; 

    # Tells Git to automatically sign every single commit you make
    signing = {
      key = "~/.ssh/id_ed25519_yubikey_main.pub"; # Points to your primary public key stub
      signByDefault = true;
    };

    # The magic ingredient: switches the signing engine from GPG to SSH
    extraConfig = {
      gpg = {
        format = "ssh";
      };
      
      # Optional: Explicitly tell git where to find your ssh-keygen if needed
      # gpg.ssh.program = "${pkgs.openssh}/bin/ssh-keygen";
    };
  };
}

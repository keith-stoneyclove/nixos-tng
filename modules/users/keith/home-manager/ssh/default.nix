{
  config,
  lib,
  pkgs,
  osConfig ? null,
  ...
}:

let

  # Safely reads the NixOS hostname (falls back to empty string if standalone)
  hostName = osConfig.networking.hostName or "";
  isSpecialHost = hostName == "skookum2";

  hasKDE = osConfig != null && (osConfig.services.desktopManager.plasma6.enable or false);

in
{
  services.ssh-agent.enable = true;

  programs.ssh = {
    enable = true;
    enableDefaultConfig = false;

    #askPassword = lib.mkIf hasGui "${pkgs.x11_ssh_askpass}/libexec/x11-ssh-askpass";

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

  # Tells ssh-agent user service to wait for gui and import KDE display variables.
  systemd.user.services.ssh-agent = lib.mkIf hasKDE {
    Unit = {
      After = [ "graphical-session.target" ];
      Requires = [ "graphical-session.target" ];
      PartOf = [ "graphical-session.target" ];
    };
    Service = {
      PassEnvironment = [
        "DISPLAY"
        "WAYLAND_DISPLAY"
        "XDG_RUNTIME_DIR"
        "SSH_ASKPASS"
      ];
      Environment = [
        "SSH_ASKPASS_REQUIRE=prefer"
      ];
    };
  };
}

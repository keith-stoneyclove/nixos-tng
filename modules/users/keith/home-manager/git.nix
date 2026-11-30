{ config, pkgs, ... }:

{
  programs.git = {
    enable = true;

    settings = {
      # Replace these with your actual details
      user.name = "keith";
      user.email = "keith@stoneyclove.net";
      # Might be able to delete after git version 3.0
      init.defaultBranch = "main";
      gpg = {
        format = "ssh";
      };
    };

    # Tells Git to automatically sign every single commit you make
    signing = {
      key = "~/.ssh/id_ed25519_sk_git-signing.pub"; # Points to your primary public key stub
      signByDefault = true;
    };

    # Switches the signing engine from GPG to SSH
    #extraConfig = {
    #  gpg = {
    #    format = "ssh";
    #  };

    # Optional: Explicitly tell git where to find your ssh-keygen if needed
    # gpg.ssh.program = "${pkgs.openssh}/bin/ssh-keygen";
    # };
  };
}

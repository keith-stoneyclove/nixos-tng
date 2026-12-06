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
      #      gpg = {
      #  format = "ssh";
      #};
    };

    # Tells Git to automatically sign every single commit you make
    signing = {
      format = "ssh";
      key = "~/.ssh/id_ed25519.pub"; # Points to your public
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

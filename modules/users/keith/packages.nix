{ config, pkgs, ...}:

{
  users.users.keith.packages = with pkgs; [
    fish
  ];

  programs.fish.enable = true;

  

}

{ config, pkgs, ...}:

{
  users.users.keith = {
    shell = pkgs.fish;
    packages = with pkgs; [
      fish
    ];
  };


  

}

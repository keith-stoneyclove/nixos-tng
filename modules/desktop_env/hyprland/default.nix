{ config, pkgs, ... }:

{

  services.xserver.displayManager.sddm.enable = true;
  programs.hyprland.enable = true;

  environment.systemPackages = with pkgs; [
    dunst
    eww-wayland
    fish
    gtklock
    kitty
    mpv
    waybar
    wlogout
    starship
    gnome.nautilus
    wezterm
    wofi
    hyprpaper
  ];

}

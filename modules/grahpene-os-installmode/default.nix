{ pkgs, ... }:

{
  #  services.udev.packages = [ pkgs.android-udev-rules ];

  environment.systemPackages = [ pkgs.chromium ];
}

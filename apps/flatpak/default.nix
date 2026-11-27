# To use flatpaks add ./apps/flatpak, then
# add the flatpak packages you need by name.
# Addtional support software will be included,
# if needed.

{ config, pkgs, ... }:

{
  services.flatpak = {
    enable = true;
  };
}

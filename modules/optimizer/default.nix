{
  config,
  lib,
  pkgs,
  ...
}:

{

  # Optimise nixo store, by replacing duplicate files.
  nix.settings = {
    auto-optimise-store = true;
  };

}

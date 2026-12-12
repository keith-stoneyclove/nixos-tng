{
  config,
  pkgs,
  libs,
  ...
}:

{
  environment.systemPackages = with pkgs; [

    audacious

    # Hardware/System Utilities
    hardinfo2
    wayland-utils
    wl-clipboard

    # protonmail-bridge-gui
    ktailctl

  ];

}

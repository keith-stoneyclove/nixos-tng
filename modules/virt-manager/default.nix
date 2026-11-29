{
  config,
  lib,
  pkgs,
  ...
}:
{
  virtualisation.libvirtd = {
    enable = true;
    qemu = {
      package = pkgs.qemu_kvm;
      runAsRoot = true;
      swtpm.enable = true;
      # Enables virtiofsd for host-to-guest folder sharing
      vhostUserPackages = with pkgs; [ virtiofsd ];
    };
  };

  # Enables clipboard sharing and USB redirection in virt-manager
  virtualisation.spiceUSBRedirection.enable = true;

  environment.systemPackages = with pkgs; [
    virt-manager
    virt-viewer
    spice-gtk
    virtiofsd
  ];
  programs.virt-manager.enable = true;
}

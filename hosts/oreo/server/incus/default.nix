{
  config,
  lib,
  pkgs,
  ...
}:

{

  imports = [
    ./proxy.nix
  ]

  environment.systemPackages = with pkgs; [
    # Virtualization packages
    qemu_kvm
    libvirt
    bridge-utils
  ];

  networking = {
    # Disable NetworkManager in favor of simple bridge configuration
    networkmanager.enable = false;
    # Use systemd-networkd for bridge management
    useNetworkd = true;
    # Required for Incus networking
    nftables.enable = true;
    # Disable firewall for simplified setup (local network only)
    firewall.enable = false;

    # Create bridge interface with NixOS
    bridges.br0 = {
      interfaces = [ "eno1" ];  # Your ethernet interface
    };

    # Configure bridge with DHCP
    interfaces.br0 = {
      useDHCP = true;
    };
  };


  virtualisation = {
    incus = {
      enable = true;
      ui.enable = true;
      preseed = {
        network = [
          {
            name = "incusbr0";
            type = "bridge";
            config = {
              "ipv4.address" = "10.0.100.1/24";
              "ipv4.nat" = "true";
            };
          }
        ];
        # storage_pools = [
        #   {
        #     name = "zfs-incus";
        #     driver "zfs";
        #     config = {
        #       source = "rpool/incus"; # Use existing ZFS dataset
        #     };
        #   };
        # ];

        profiles = [
          {
            name = "default";
            devices = {
              eth0 = {
                name = "eth0";
                network = "incusbr0";
                type = "nic";
              };
              root = {
                path = "/";
                pool = "zfs-incus";
                type = "disk";
              };
            };
          }
        ];
      };
    };

    # Also enable libvirtd for virt-manager
    libvirtd = {
      enable = true; 
      qemu = {
        package = pkgs.qemu_kvm;
        #ovmf.enable = true;
        #ovmf.packages = [ pkgs.OVMF ];
      };
    };
  };

  services.nginx.virtualHosts = {
    "vm.stoneyclove.net" = {
      forceSSL = true;
      enableACME = true;
      acmeRoot = null;
      locations."/" = {
        proxyPass = "https://localhost:48080";
        proxyWebsockets = true;
      };
    };
  };
}

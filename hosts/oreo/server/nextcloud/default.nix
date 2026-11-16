{ config, lib, pkgs, ... }:

{
  services.nginx = {
    virtualHosts = {
      "nc.stoneyclove.net" = {
        forceSSL = true;
        enableACME = true;
<<<<<<< HEAD
        acmeRoot = null;
      };

  };
=======
#        serverAliases = [ "lcsw.stoneyclove.net" ];
        acmeRoot = null;
      };

#      "stun.stoneyclove.net" = {
#        locations."/" = {
#          proxyPass = "http://localhost:3478/";
#          proxyWebsockets = true;   
#        };
#      };
#
#      "signal.stoneyclove.net" = {
#        locations."/" = {
#          proxyPass = "http://192.168.2.200:8080/";
#          proxyWebsockets = true;
#        };
#      };
    };
  };

#  environment.systemPackages = [
#    pkgs.geoipWithDatabase
#    pkgs.coturn
#    pkgs.janus-gateway
#    pkgs.nats-server
#  ];
#
#  environment.etc.janus = {
#    enable = true;
#    target = "janus/janus.jcfg";
#    text = ''
      # Test text'
#      media: {
#              ipv6 = false
#              rtp_port_range = "20000-40000"
#      }
#      nat: {
#             stun_server = "stun.stoneyclove.net"
#             stun_port = 3478 
#             nice_debug = false
#             full_trickle = true
#             turn_server = "stun.stoneyclove.net"
#             turn_port = 3478
#             turn_rest_api_key = "testkey"
#      }
#    '';
#  };
#
#  environment.etc.janus_http = {
#    enable = true;
#    source = ./janus/janus.transport.http.jcfg;
#    target = "janus/janus.transport.http.jcfg";
#  };
#
#  environment.etc.janus_websockets = {
#    enable = true;
#    source = ./janus/janus.transport.websockets.jcfg;
#    target = "janus/janus.transport.websockets.jcfg";
#  };

#  age.secrets.nextcloud_coturn_password = {
#    file = ../secrets/nextcloud/coturn_password.age;
#    owner = "turnserver";
#    group = "turnserver";
#  };

#  services.coturn = {
#    enable = true;
#    use-auth-secret = true;
#    static-auth-secret-file = config.age.secrets.nextcloud_coturn_password.path;
#    listening-port = 3478;
#    realm = "stun.stoneyclove.net";
#    extraConfig = ''
#      fingerprint
#      total-quota=100
#      bps-capacity=0
#      stale-nonce
#      no-multicast-peers
#    '';
#  };
>>>>>>> refs/remotes/origin/main

  age.secrets.nextcloud_admin_password = { 
    file = ../secrets/nextcloud/admin_password.age;
    owner = "nextcloud";
    group = "nextcloud";
  };

  services.nextcloud = {
    enable = true;
    package = pkgs.nextcloud31;
    hostName = "nc.stoneyclove.net";
 
    phpOptions = {
      "opcache.interned_strings_buffer" = "20";
      "opcache.memory_consumption" = "512";
    };

    database.createLocally = true;

    configureRedis = true;

    https = true;

    autoUpdateApps.enable = true;
    extraAppsEnable = true;
    
    config = {
      dbtype = "pgsql";
      adminuser = "admin";
      adminpassFile = config.age.secrets.nextcloud_admin_password.path;
    };
    
    settings = {
      default_phone_region = "US";
      overwriteprotocol = "https";
      loglevel = 2;
      log_type = "file";
      trusted_domains = [ "lcsw.stoneyclove.net" ]; 
    };
  };
}

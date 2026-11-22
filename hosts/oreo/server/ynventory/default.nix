{ config, pkgs, ... }:

{
  imports = [ ../users/993-ynventory.nix ];

  age.secrets.ynventoryPassword = {
    file = ../secrets/ynventory/password.age;
  };

  systemd.tmpfiles.rules = [ "d /var/lib/ynventory/postgresql 1774 ynventory ynventory" ];

  # Ynventory - Magic: The Gathering docker/podman config
  #              for Nixos.

  virtualisation.oci-containers.containers."ynventory-postgresql" = {
    autoStart = true;
    image = "postgres";
    ports = [ "5432:5432" ];
    user = "ynventory:ynventory";
    environment = {
      POSTGRES_DB="ynventory";
      POSTGRES_USER="ynentory";
      POSTGRES_PASSWORD= config.age.secrets.ynventoryPassword.path;
      PGDATA="/var/lib/postgresql/data/pgdata";
    };
    volumes = [
      "/var/lib/ynventory/postgresql:/var/lib/postgresql/data"
    ]; 
  };

  virtualisation.oci-containers.containers."ynventory-backend" = {
    autoStart = true;
    image = "suterdev/ynventory.backend";
    ports = [ "5192:80" ];
    environment = {
      POSTGRES_HOST="ynventory-postgresql";
      POSTGRES_DB="yventory";
      POSTGRES_USER="yventory";
      POSTGRES_PASSWORD= config.age.secrets.ynventoryPassword.path;
    };
    dependsOn = [ "ynventory-postgresql" ];
  };

  virtualisation.oci-containers.containers."ynventory-frontend" = {
    image = "suterdev/ynventory.frontend";
    autoStart = true;
    ports = [ "8080:80" ];
    dependsOn = [ "ynventory-backend" "ynventory-postgresql" ];
  };

}
    

{ config, lib, pkgs, ... }:

{

  services.postgresqlBackup = {
    enable = true;
    startAt = "*-*-* 01:45:00";
    backupAll = true;
    location = "/mnt/backup/postgresql";
    compression = "gzip";
  };

  systemd.services.postgresqlBackup = {
    onSuccess = [ "notify-success@postgresqlBackup.service" ];
  };

  systemd.services.postgresqlBackup = {
    onFailure = [ "notify-failure@postgresqlBackup.service" ];
  };

  systemd.services."notify-success@" = {
    description = "Notify that %i has Successed.";
    script = ''curl -d "%i successful" https://ntfy.stoneyclove.net/oreo_server'';
  };
  systemd.services."notify-failure@" = {
    description = "Notify that %i has failed.";
    script = ''curl -d "%i has failed" https://ntfy.stoneyclove.net/oreo_server'';
  };
}

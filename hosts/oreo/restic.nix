{ config, lib, pkgs, ... }:

{

  age.secrets = {
    "restic/env" = {
      file = ../../secrets/restic/env.age;
      owner = "restic";
      group = "restic";
      mode = "0400";
    };
    "restic/repo" = {
      file = ../../secrets/restic/repo.age;
      owner = "restic";
      group = "restic";
      mode = "0400";
    };
    "restic/password" = {
      file = ../../secrets/restic/password.age;
      owner = "restic";
      group = "restic";
      mode = "0400";
    };
  };

  environment.systemPackages = with pkgs; [
    backblaze-b2
    restic 
  ];

  services.restic.backups = {
    daily = {
      initialize = true;

      paths = [
        "/var/lib/minetest"
        "/var/lib/hass/backups"
        "/var/lib/mealie/backups"
        "/var/lib/jellyfin/data/backups"
      ];

      pruneOpts = [
        "--keep-daily 7"
        "--keep-weekly 5"
        "--keep-monthly 12"
      ];

      timerConfig = {
        OnCalendar = "daily";
        Persistent = true;
      };

      environmentFile = config.age.secrets."restic/env".path;
      repositoryFile = config.age.secrets."restic/repo".path;
      passwordFile = config.age.secrets."restic/password".path;
    };
  };

  users = {
    users.restic = {
      group = "restic";
      isSystemUser = true;
    };
    groups.restic = {};
  };

  security.wrappers.restic = {
    source = lib.getExe pkgs.restic;
    owner = "restic";
    group = "restic";
    permissions = "500";
    capabilities = "cap_dac_read_search+ep";
  };

  systemd.services.restic-backups-daily.onSuccess = [ "notify-success@restic-backup-daily.service"];
  
  systemd.services."notify-success@" = {
    enable = true;
    description = "Sucess notification of %i";
    script = ''
      ${pkgs.curl}/bin/curl -d "🖥 - Daily Backup Successful - $(date)" "https://ntfy.stoneyclove.net/backups"
      echo "🖥 - Daily Backup Successful - " $(date) >> /var/log/restic.log
    '';
  };

  systemd.services.restic-backups-daily.onFailure = [ "notify-failure@restic-backup-daily.service"];
  
  systemd.services."notify-failure@" = {
    enable = true;
    description = "Failure notification of %i";
    script = ''
      ${pkgs.curl}/bin/curl -d "🚨 - Daily Backup Failed  - $(date) 🚨" https://ntfy.stoneyclove.net/backups
      echo "🚨 - Daily Backup Failed  - $(date) 🚨" >> /var/log/restic.log
    '';
  };
}#

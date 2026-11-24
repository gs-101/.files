{ config, ... }:
{
  services = {
    postgresqlBackup = {
      enable = true;
      backupAll = true;
    };
    restic.backups.google-drive = {
      exclude = [
        "/var/lib/postgresql"
      ];
      paths = [
        config.services.postgresqlBackup.location
      ];
    };
  };
}

{ config, ... }:
{
  services = {
    mysqlBackup = {
      enable = true;
      databases = [ config.services.grimmory.database.name ];
      singleTransaction = true;
    };
    restic.backups.google-drive = {
      exclude = [
        "/var/lib/mysql"
      ];
      paths = [
        config.services.mysqlBackup.location
      ];
    };
  };
}

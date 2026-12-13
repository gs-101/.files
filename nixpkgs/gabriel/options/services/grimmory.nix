{ config, ... }:
{
  services.grimmory = {
    enable = true;
    database.passwordFile = config.sops.secrets.grimmory.path;
    environment.DISK_TYPE = "LOCAL";
  };
  sops.secrets.grimmory = { };
}

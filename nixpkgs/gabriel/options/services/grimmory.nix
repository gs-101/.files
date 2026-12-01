{ config, ... }:
{
  services.grimmory = {
    enable = true;
    database.passwordFile = config.sops.secrets.grimmory.path;
    domain = "grimmory.gs-101.dev";
  };
  sops.secrets.grimmory = { };
}

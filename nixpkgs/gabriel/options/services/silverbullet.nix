{ config, ... }:
{
  services.silverbullet = {
    enable = true;
    envFile = config.sops.secrets.silverbullet.path;
  };
  sops.secrets.silverbullet = { };
}

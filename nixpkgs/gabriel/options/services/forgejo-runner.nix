{ config, ... }:
{
  services.forgejo-runner.instances.default = {
    enable = true;
    secrets.server.connections.default.token_url = config.sops.secrets.forgejo_actions_runner.path;
    settings = {
      runner.labels = [
        "ubuntu-latest:docker://ghcr.io/catthehacker/ubuntu:act-latest"
      ];
      server.connections.default = {
        url = config.services.forgejo.settings.server.ROOT_URL;
        uuid = "93fb43e9-b8ba-414f-81f2-18d0b556664d";
      };
    };
  };
  sops.secrets.forgejo_actions_runner = { };
}

{ config, ... }:
{
  services.grimmory = {
    enable = true;
    database.passwordFile = config.sops.secrets.grimmory.path;
    domain = "grimmory.gs-101.dev";
    # Mitigate CVE-2026-114938 until nixos-unstable updates grimmory to 3.5.1.
    environment.JAVA_TOOL_OPTIONS = "-XX:-UseBASE64Intrinsics";
  };
  sops.secrets.grimmory = { };
}

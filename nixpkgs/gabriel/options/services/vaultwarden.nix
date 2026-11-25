{
  services.vaultwarden = {
    enable = true;
    config = {
      IP_HEADER = "X-Forwarded-For";
      ROCKET_PORT = 8222;
      SIGNUPS_ALLOWED = "false";
    };
  };
}

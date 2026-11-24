{
  services.karakeep = {
    enable = true;
    extraEnvironment = {
      PORT = "1234";
      # Enable registration for the first user, then disable it.
      DISABLE_SIGNUPS = "false";
      DISABLE_NEW_RELEASE_CHECK = "true";
    };
  };
}

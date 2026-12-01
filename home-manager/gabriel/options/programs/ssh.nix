{
  programs.ssh = {
    enable = true;
    enableDefaultConfig = false;
    settings = {
      "*" = {
        AddKeysToAgent = "yes";
      };
      "git.gs-101.dev" = {
        hostname = "nix-server";
        user = "forgejo";
      };
    };
  };
}

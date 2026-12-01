{ pkgs, ... }:
{
  programs.rbw = {
    enable = true;
    settings = {
      base_url = "https://vaultwarden.gs-101.dev";
      email = "vaultwarden@gs-101.dev";
      pinentry = pkgs.pinentry-qt;
    };
  };
}

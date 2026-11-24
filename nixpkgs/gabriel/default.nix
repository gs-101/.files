{
  imports = [
    ./options/i18n.nix
    ./options/nix.nix
    ./options/nixpkgs.nix
    ./options/services/openssh.nix
    ./options/services/restic.nix
    ./options/services/tailscale.nix
    ./options/sops.nix
    ./options/users.nix
    ./options/virtualisation.nix
  ];
  environment.defaultPackages = [ ];
  hardware.graphics.enable = true;
  programs = {
    dconf.enable = true;
    nano.enable = false;
    nix-ld.enable = true;
  };
  security.rtkit.enable = true;
}

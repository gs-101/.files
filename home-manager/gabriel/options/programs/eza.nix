{
  home.shellAliases.ls = "eza";
  programs.eza = {
    enable = true;
    extraOptions = [
      "--all"
      "--classify=auto"
      "--group-directories-first"
      "--hyperlink"
      "--short-nix"
    ];
    icons = "auto";
  };
}

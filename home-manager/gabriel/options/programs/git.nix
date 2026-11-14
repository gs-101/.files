{
  config,
  lib,
  pkgs,
  ...
}:
let
  ssh-key = "${config.home.homeDirectory}/.ssh/id_ed25519_personal";
in
{
  home.packages = [
    pkgs.git-toolbelt
    pkgs.git-wt
  ];
  programs = {
    bash.initExtra = lib.mkIf config.programs.bash.enable ''
      eval "$(${lib.getExe pkgs.git-wt} --init bash)"
    '';
    git = {
      enable = true;
      ignores = [
        "*-autoloads.el"
        "*-pkg.el"
        "*.elc"
        ".direnv/"
      ];
      lfs.enable = true;
      package = pkgs.gitFull;
      settings = {
        core = {
          sshCommand = "ssh -i ${ssh-key} -o IdentitiesOnly=yes";
        };
        github = {
          user = "gs-101";
        };
        init = {
          defaultBranch = "main";
        };
        merge = {
          ff = "only";
        };
        sendemail = {
          annotate = true;
          sendmailCmd = "${lib.getExe pkgs.msmtp}";
        };
        user = {
          email = "git@gs-101.dev";
          name = "Gabriel Santos";
        };
        wt = {
          basedir = "..";
        };
      };
      signing = {
        format = "ssh";
        key = "${ssh-key}.pub";
        signByDefault = true;
      };
    };
    kitty.enableGitIntegration = true;
  };
}

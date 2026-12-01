{
  config,
  lib,
  pkgs,
  ...
}:
let
  sshKeys = {
    gs-101 = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAINMEA4i9g7BFZQFRbEFitD69+CkUZcKdp6CjJe2+JXdg";
    gbr-ufs = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIJ1QQKs25HTyjCK9EjmbJNHmYxrxfBgdtu53bjHZ9Ypi";
    theviber707 = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIPtiM6+ohXN3rVFDHLR1pjYk36znRPpuZwdsjaOK6kgp";
  };
  rbwSocket = "$XDG_RUNTIME_DIR/rbw/ssh-agent-socket";
  pubKeyFile = name: pkgs.writeText "id_ed25519_${name}.pub" "${sshKeys.${name}}\n";
  sshCommandFor =
    account: "ssh -i ${pubKeyFile account} -o IdentitiesOnly=yes -o IdentityAgent=${rbwSocket}";
  gitSshKeygen = pkgs.writeShellScript "git-ssh-keygen" ''
    export SSH_AUTH_SOCK="${rbwSocket}"
    exec ${lib.getExe' pkgs.openssh "ssh-keygen"} "$@"
  '';
  mkGitHubIdentity =
    {
      account,
      email,
      name,
    }:
    let
      contents = {
        core.sshCommand = sshCommandFor account;
        user = {
          inherit email name;
          signingKey = "key::${sshKeys.${account}}";
        };
      };
    in
    map
      (pattern: {
        condition = "hasconfig:remote.*.url:${pattern}";
        inherit contents;
      })
      [
        "git@github.com:${account}/**"
        "ssh://git@github.com/${account}/**"
        "https://github.com/${account}/**"
      ];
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
      includes =
        mkGitHubIdentity {
          account = "gbr-ufs";
          email = "gabriel.santosdesouza@dcomp.ufs.br";
          name = "Gabriel Santos de Souza";
        }
        ++ mkGitHubIdentity {
          account = "theviber707";
          email = "341695751+theviber707@users.noreply.github.com";
          name = "The Viber";
        };
      lfs.enable = true;
      package = pkgs.gitFull;
      settings = {
        core = {
          sshCommand = sshCommandFor "gs-101";
        };
        github = {
          user = "gs-101";
        };
        gpg.ssh = {
          program = "${gitSshKeygen}";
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
        key = "key::${sshKeys.gs-101}";
        signByDefault = true;
      };
    };
    kitty.enableGitIntegration = true;
  };
}

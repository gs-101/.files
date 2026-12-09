{
  lib,
  pkgs,
  ...
}:
{
  home = {
    activation = {
      setBackupExtension = lib.hm.dag.entryBefore [ "checkLinkTargets" ] ''
        export HOME_MANAGER_BACKUP_EXT="backup"
        export HOME_MANAGER_BACKUP_OVERWRITE="1"
      '';
    };
    homeDirectory = "/home/gabriel";
    packages = with pkgs; [
      cryptsetup
      gimp
      gitu
      inkscape
      monero-cli
      llm-agents.agent-browser
      llm-agents.semble
      llm-agents.pdfvision
      tor-browser
      waypipe
      wrkflw
      zotero
    ];
    sessionVariables = {
      NIXOS_OZONE_WL = 1;
    };
    username = "gabriel";
    stateVersion = "25.11";
  };
}

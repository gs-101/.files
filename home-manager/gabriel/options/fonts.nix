{ config, pkgs, ... }:
{
  fonts.fontconfig = {
    enable = true;
    configFile.extra-default-fonts = {
      enable = true;
      priority = 52;
      settings = {
        description = "Set extra default generic fonts";
        alias = [
          {
            "@binding" = "same";
            family = "cursive";
            prefer.family = [
              "Shantell Sans"
              "Pecita"
              "LXGW WenKai"
              "Noto Rashi Hebrew"
              "Noto Nastaliq Urdu"
              "Alcarin Tengwar"
              "Symbols Nerd Font"
            ];
          }
          {
            "@binding" = "same";
            family = "fantasy";
            prefer.family = [
              "Alcarin Tengwar"
              "Aporetic Serif"
              "Noto Serif"
              "Noto Serif CJK SC"
              "Noto Serif CJK JP"
              "Noto Serif CJK KR"
              "Noto Serif Hebrew"
              "Symbols Nerd Font"
            ];
          }
          {
            "@binding" = "same";
            family = "math";
            prefer.family = [
              "STIX Two Math"
              "NewComputerModern Math"
              "Noto Sans Math"
              "DejaVu Math TeX Gyre"
            ];
          }
          {
            "@binding" = "same";
            family = "system-ui";
            prefer.family = config.fonts.fontconfig.defaultFonts.sansSerif;
          }
          {
            "@binding" = "same";
            family = "ui-rounded";
            prefer.family = [
              "Rounded Mgen+ 1p"
              "Shanggu Round JP"
              "Noto Sans"
              "Noto Sans CJK SC"
              "Noto Sans CJK JP"
              "Noto Sans CJK KR"
              "Noto Sans Hebrew"
              "Alcarin Tengwar"
              "Symbols Nerd Font"
            ];
          }
        ];
      };
    };
    defaultFonts = {
      emoji = [
        "Noto Color Emoji"
        "Noto Emoji"
      ];
      monospace = [
        "Monaspace Argon"
        "Noto Sans Mono"
        "Noto Sans Mono CJK SC"
        "Noto Sans Mono CJK JP"
        "Noto Sans Mono CJK KR"
        "Noto Rashi Hebrew"
        "Alcarin Tengwar"
        "Symbols Nerd Font Mono"
      ];
      sansSerif = [
        "Aporetic Sans"
        "Noto Sans"
        "Noto Sans CJK SC"
        "Noto Sans CJK JP"
        "Noto Sans CJK KR"
        "Noto Sans Hebrew"
        "Alcarin Tengwar"
        "Symbols Nerd Font"
      ];
      serif = [
        "Aporetic Serif"
        "Noto Serif"
        "Noto Serif CJK SC"
        "Noto Serif CJK JP"
        "Noto Serif CJK KR"
        "Noto Serif Hebrew"
        "Alcarin Tengwar"
        "Symbols Nerd Font"
      ];
    };
  };
  home.packages = with pkgs; [
    alcarin-tengwar
    aporetic
    lxgw-wenkai
    monaspace
    nerd-fonts.symbols-only
    newcomputermodern
    noto-fonts
    noto-fonts-cjk-sans
    noto-fonts-cjk-serif
    noto-fonts-color-emoji
    noto-fonts-monochrome-emoji
    pecita
    rounded-mgenplus
    shanggu-fonts.round
    shantell-sans
    stix-two
  ];
}

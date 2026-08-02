{ pkgs, ... }:

{
  fonts.packages = with pkgs; [
    nanum
    noto-fonts
    dejavu_fonts
    jetbrains-mono
    liberation_ttf
    font-awesome_6
    noto-fonts-cjk-sans
    noto-fonts-cjk-serif
    noto-fonts-color-emoji
    nerd-fonts.jetbrains-mono
  ];
}

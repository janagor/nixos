{ self, pkgs, ... }:

{
  programs.neovim = {
    enable = true;
    defaultEditor = true;
    viAlias = true;
    vimAlias = true;
    withPython3 = true;
    withRuby = true;
  };

  # Whole tree from the repo is linked into ~/.config/nvim.
  xdg.configFile.nvim.source = self + /config/nvim;

  home.packages = with pkgs; [
    stylua
    lua-language-server
  ];
}

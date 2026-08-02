# Home-manager modules for this user's programs.
# Native configs live under ../../config/<program>/ and are wired here.
{ ... }:

{
  imports = [
    ../../modules/home/direnv.nix
    ../../modules/home/doom-emacs.nix
    ../../modules/home/firefox.nix
    ../../modules/home/ghostty.nix
    ../../modules/home/neovim.nix
    ../../modules/home/packages.nix
    ../../modules/home/shell.nix
    ../../modules/home/tmux.nix
  ];

  home = {
    username = "janagorski";
    homeDirectory = "/home/janagorski";
    stateVersion = "25.11";
  };
}

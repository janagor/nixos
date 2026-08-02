{ ... }:

{
  imports = [
    ./packages.nix
    ./programs/direnv.nix
    ./programs/doom.nix
    ./programs/firefox.nix
    ./programs/shell.nix
    ./programs/tmux.nix
  ];

  home = {
    username = "janagorski";
    homeDirectory = "/home/janagorski";
    stateVersion = "25.11";
  };
}

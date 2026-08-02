{ self, pkgs, ... }:

{
  programs.tmux = {
    enable = true;
    shortcut = "a";
    baseIndex = 1;

    plugins = with pkgs.tmuxPlugins; [
      sensible
      resurrect
      continuum
      prefix-highlight
    ];

    extraConfig = builtins.readFile (self + /config/tmux/tmux.conf);
  };
}

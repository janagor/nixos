{ pkgs, ... }:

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

    extraConfig = ''
      set -g @continuum-restore 'on'
      set -g @continuum-save-interval '15'
      set -g @continuum-save 'on'

      set -g status-right '#{prefix_highlight} | %a %Y-%m-%d %H:%M'
    '';
  };
}

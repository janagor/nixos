{ pkgs, ... }:

{
  programs.zsh = {
    enable = true;

    initContent = ''
      source ${pkgs.zplug}/share/zplug/init.zsh

      zplug "zsh-users/zsh-completions"
      zplug "zsh-users/zsh-autosuggestions"
      zplug "z-shell/zsh-navigation-tools"
      zplug "mrjohannchang/zsh-interactive-cd"
      zplug "zsh-users/zsh-syntax-highlighting"
      if ! zplug check; then
        zplug install
      fi
      zplug load
    '';

    oh-my-zsh = {
      enable = true;
      plugins = [ "git" ];
      theme = "obraun";
    };
  };

  programs.starship.enable = true;
}

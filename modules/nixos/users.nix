{ pkgs, ... }:

{
  users.defaultUserShell = pkgs.zsh;

  # Required so zsh can be used as a login shell; user config lives in home-manager.
  programs.zsh.enable = true;

  users.users.janagorski = {
    isNormalUser = true;
    shell = pkgs.zsh;
    extraGroups = [
      "wheel"
      "docker"
    ];
  };
}

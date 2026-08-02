{ self, ... }:

{
  programs.ghostty = {
    enable = true;
    enableZshIntegration = true;
    # Keep settings empty so HM does not overwrite config/ghostty/config.
  };

  xdg.configFile.ghostty.source = self + /config/ghostty;
}

{ self, ... }:

{
  programs.doom-emacs = {
    enable = true;
    doomDir = self + /config/doom;
  };
}

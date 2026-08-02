{ ... }:

{
  programs.dconf.enable = true;

  services.xserver = {
    enable = true;
    xkb.layout = "pl";
    windowManager.qtile.enable = true;
  };

  services.libinput.enable = true;
}

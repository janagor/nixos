{ pkgs, ... }:

{
  programs.dconf.enable = true;

  services.xserver = {
    enable = true;
    xkb.layout = "pl";
    windowManager.qtile = {
      enable = true;
      # nixpkgs qtile 0.36.0 fails a flaky repl_server test.
      package = pkgs.python3.pkgs.qtile.overridePythonAttrs (_old: {
        doCheck = false;
      });
    };
  };

  services.libinput.enable = true;
}

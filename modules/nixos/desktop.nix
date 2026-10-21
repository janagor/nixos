{ pkgs, ... }:

{
  programs.dconf.enable = true;

  services.xserver = {
    enable = true;
    xkb.layout = "pl";
    windowManager.qtile = {
      enable = true;
      # Keep callPackage `.override` (needed by the NixOS qtile module);
      # skip flaky repl_server test from nixpkgs 0.36.0.
      package = pkgs.python3.pkgs.qtile.overrideAttrs (_: {
        doCheck = false;
        doInstallCheck = false;
        dontUsePytestCheck = true;
      });
    };
    windowManager.xmonad = {
      enable = true;
      enableContribAndExtras = true;
      extraPackages = hp: [ hp.X11 ];
      config = builtins.readFile ../../config/xmonad/xmonad.hs;
    };
  };

  services.libinput.enable = true;
}

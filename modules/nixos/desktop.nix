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
  };

  services.libinput.enable = true;
}

{ lib, pkgs, ... }:

let
  gtkSchemaDir = "${pkgs.glib.getSchemaDataDirPath pkgs.gtk3}/glib-2.0/schemas";
  forticlientGui = pkgs.writeShellScriptBin "forticlient-gui" ''
    export GSETTINGS_SCHEMA_DIR="${gtkSchemaDir}"
    export NIX_LD="/run/current-system/sw/share/nix-ld/lib/ld.so"
    export NIX_LD_LIBRARY_PATH="/run/current-system/sw/share/nix-ld/lib"
    exec /opt/forticlient/forticlient-cli gui "$@"
  '';
in

{
  imports = [
    ../../hardware-configuration.nix
    ../../modules/nixos
  ];

  system.stateVersion = "25.11";
  services.forticlient.enable = true;
  services.forticlient.extraLibraries = [ pkgs.libgbm ];
  environment.systemPackages = [ (lib.hiPrio forticlientGui) ];
}

{ ... }:

{
  # Daemon + system package; required for TeamViewer to work on NixOS.
  services.teamviewer.enable = true;
}

{ inputs, pkgs, ... }:

let
  unstablePkgs = inputs.nixpkgs-unstable.legacyPackages.${pkgs.stdenv.hostPlatform.system};
  # Rebuild the 26.2.5 source with the stable toolchain: the unstable
  # binary needs GLIBC_2.43, while this system provides GLIBC_2.42.
  mesaFromUnstableSource = mesa: mesa.overrideAttrs (_: {
    version = unstablePkgs.mesa.version;
    src = unstablePkgs.mesa.src;
  });
in
{
  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
  };

  hardware.enableRedistributableFirmware = true;

  hardware.graphics = {
    enable = true;
    enable32Bit = true;
    package = mesaFromUnstableSource pkgs.mesa;
    package32 = mesaFromUnstableSource pkgs.pkgsi686Linux.mesa;
  };
}

{ inputs, pkgs, ... }:

let
  unstablePkgs = inputs.nixpkgs-unstable.legacyPackages.${pkgs.stdenv.hostPlatform.system};
  # Build the unstable Mesa recipe with the stable system toolchain so its
  # drivers can be loaded by programs using this system's glibc.
  mesaFromUnstable = packageSet:
    packageSet.callPackage (inputs.nixpkgs-unstable + "/pkgs/development/libraries/mesa") {
      mesa-libclc = packageSet.callPackage
        (inputs.nixpkgs-unstable + "/pkgs/by-name/me/mesa-libclc/package.nix")
        { };
      venus-protocol = packageSet.callPackage
        (inputs.nixpkgs-unstable + "/pkgs/by-name/ve/venus-protocol/package.nix")
        { };
      wayland-protocols = unstablePkgs.wayland-protocols;
    };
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
    package = mesaFromUnstable pkgs;
    package32 = mesaFromUnstable pkgs.pkgsi686Linux;
  };
}

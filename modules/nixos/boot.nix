{ ... }:

{
  boot = {
    kernel.sysctl = {
      "kernel.perf_event_paranoid" = 0;
      "kernel.kptr_restrict" = 0;
    };
    # Hibernate resume from swapfile on the root filesystem.
    kernelParams = [ "resume_offset=22937600" ];
    resumeDevice = "/dev/disk/by-uuid/703be1ff-df90-47aa-aae4-edb210a10d16";

    loader = {
      efi.canTouchEfiVariables = true;
      grub = {
        enable = true;
        device = "nodev";
        efiSupport = true;
        useOSProber = true;
      };
    };
  };
}

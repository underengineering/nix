{lib, ...}: {
  fileSystems = {
    "/" = {
      device = "/dev/disk/by-label/NIXROOT";
      fsType = "btrfs";
      options = ["noatime" "nodiratime"];
    };
    "/boot" = {
      device = "/dev/disk/by-label/NIXBOOT";
      fsType = "vfat";
      options = ["noatime" "nodiratime"];
    };
  };

  hardware.cpu.amd.updateMicrocode = true;

  boot = {
    # To use the custom native kernel from overlays/kernel.nix:
    # kernelPackages = pkgs.linux_custom_lenowo;
    # kernelPatches = [
    #   {
    #     name = "BORE";
    #     patch = ../../patches/kernel/bore-7.2.patch;
    #   }
    # ];
    initrd.availableKernelModules = [
      "amdgpu"
      "nvme"
      "xhci_pci"
      "usbhid"
      "usb_storage"
      "sd_mod"
      "sdhci_pci"
    ];
    kernelModules = ["kvm-amd"];
    kernelParams = [
      "mitigations=off"
      "initcall_blacklist=acpi_cpufreq"
      "amd_pstate=active"
      "nowatchdog"
    ];
  };

  nix.settings.max-jobs = lib.mkDefault 16;
}

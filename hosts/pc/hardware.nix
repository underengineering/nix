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

  hardware.cpu.intel.updateMicrocode = true;

  boot = {
    initrd.availableKernelModules = [
      "amdgpu"
      "nvme"
      "xhci_pci"
      "usbhid"
      "usb_storage"
      "sd_mod"
      "sdhci_pci"
    ];
    kernelModules = ["kvm-intel"];
    kernelParams = [
      "mitigations=off"
      "nowatchdog"
    ];
  };

  nix.settings.max-jobs = lib.mkDefault 16;
}

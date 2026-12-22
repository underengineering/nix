{
  lib,
  pkgs,
  ...
}: {
  virtualisation.libvirtd.enable = true;

  # Prevent libvirtd from starting automatically
  systemd.services.libvirtd.wantedBy = lib.mkForce [];

  virtualisation.podman = {
    enable = true;
    dockerCompat = true;
    dockerSocket.enable = true;
  };

  environment.systemPackages = with pkgs; [
    fuse-overlayfs
    podman-compose
    virtiofsd
  ];
}

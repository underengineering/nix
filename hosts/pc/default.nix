{
  imports = [
    ../common
    ./hardware.nix
    ../../modules/nixos/desktop.nix
  ];

  networking.hostName = "pcpc";

  services.openssh = {
    enable = true;
    openFirewall = true;
  };

  home-manager.users.mika = import ../../home/desktop.nix;
}

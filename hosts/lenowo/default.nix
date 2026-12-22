{
  imports = [
    ../common
    ./hardware.nix
    ../../modules/nixos/desktop.nix
  ];

  networking.hostName = "lenowo";

  services.tlp.enable = true;
  hardware.bluetooth.enable = true;

  home-manager.users.mika = import ../../home/desktop.nix;
}

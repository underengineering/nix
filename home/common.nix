{
  config,
  lib,
  ...
}: {
  imports = [
    ../modules/home/common
  ];

  options.my.flakePath = lib.mkOption {
    type = lib.types.str;
    default = "${config.home.homeDirectory}/.config/nix";
    description = "Absolute path to this Nix configuration checkout for out-of-store symlinks.";
  };

  config = {
    home.stateVersion = "23.05";
    systemd.user.startServices = "sd-switch";
  };
}

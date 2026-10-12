{inputs}: {
  pkgs,
  config,
  lib,
  ...
}: {
  imports = [
    (import ./firefox {inherit inputs;})
    ./quickshell
    ./dunst
    ./hyprland
    ./hyprpaper
    ./kitty
    ./swaylock
    ./vscodium
  ];
}

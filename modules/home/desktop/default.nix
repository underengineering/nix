{
  config,
  pkgs,
  ...
}: let
  scripts = import ../../../pkgs/scripts.nix {inherit pkgs;};
in {
  imports = [
    ./dunst.nix
    ./firefox.nix
    ./fonts.nix
    ./hyprland.nix
    ./kitty.nix
    ./quickshell.nix
    ./themes.nix
    ./vscodium.nix
  ];

  programs.mpv.enable = true;
  xdg.configFile."mpv/mpv.conf".source = ../../../config/mpv/mpv.conf;

  # https://www.freedesktop.org/software/systemd/man/latest/tmpfiles.d.html
  systemd.user.tmpfiles.rules = ["d /tmp/Downloads 0700 - - - -"];

  home = {
    file.Downloads.source = config.lib.file.mkOutOfStoreSymlink "/tmp/Downloads";
    sessionVariables.NIXOS_OZONE_WL = "1";
    packages =
      (with pkgs; [
        qbittorrent
        ungoogled-chromium
        virt-manager
        wireshark

        brightnessctl
        grim
        libnotify
        slurp
        swappy
        swayidle
        swaylock-effects
        wf-recorder
        wl-clipboard
        xdg-utils
      ])
      ++ scripts.wayland;
  };
}

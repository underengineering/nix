{
  config,
  pkgs,
  ...
}: {
  services.dunst = {
    enable = true;
    iconTheme = {
      package = pkgs.gruvbox-dark-icons-gtk;
      name = "oomox-gruvbox-dark";
    };
  };

  xdg.configFile."dunst/dunstrc.d/50-user.conf".source = ../../../config/dunst/dunstrc;
  systemd.user.services.dunst.Unit.X-Reload-Triggers = [
    "${config.xdg.configFile."dunst/dunstrc.d/50-user.conf".source}"
  ];
}

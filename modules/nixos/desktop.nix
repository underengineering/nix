{
  lib,
  pkgs,
  ...
}: {
  services.dbus = {
    enable = true;
    implementation = "broker";
  };

  programs.hyprland.enable = true;

  services.greetd = {
    enable = true;
    restart = true;
    settings.default_session = {
      command = "${lib.getExe pkgs.tuigreet} -r -t -c start-hyprland";
      user = "greeter";
    };
  };

  xdg.portal = {
    enable = true;
    extraPortals = [
      pkgs.xdg-desktop-portal-gtk
    ];
    config = {
      common.default = ["gtk"];
      hyprland.default = ["hyprland" "gtk"];
    };
  };

  programs.gdk-pixbuf.modulePackages = [pkgs.librsvg];

  environment.systemPackages = with pkgs; [
    libva-utils
    mesa-demos
  ];

  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };
}

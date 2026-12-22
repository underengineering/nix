{pkgs, ...}: {
  wayland.windowManager.hyprland = {
    enable = true;
    portalPackage = null;
    configType = "lua";
    extraConfig = builtins.readFile ../../../config/hyprland.lua;
  };

  home.packages = [pkgs.hyprpaper];
  xdg.configFile."hypr/hyprpaper.conf".source = pkgs.replaceVars ../../../config/hyprpaper.conf {
    wallpaper = "${../../../wallpapers/e7d53cc7bac3a63a79b25e1bac7b776f0678d234_s2_n1_y1.png}";
  };
}

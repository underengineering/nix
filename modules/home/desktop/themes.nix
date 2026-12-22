{
  config,
  pkgs,
  ...
}: {
  home = {
    packages = [pkgs.dconf];

    pointerCursor = {
      enable = true;
      gtk.enable = true;
      x11.enable = true;
      package = pkgs.capitaine-cursors-themed;
      name = "Capitaine-Cursors-(Gruvbox)";
      size = 32;
    };

    # Set up a symlink for flatpak apps, needs an override
    file.".themes".source = "${pkgs.orchis-theme-gruvbox}/share/themes";
  };

  gtk = {
    enable = true;
    iconTheme = {
      package = pkgs.gruvbox-dark-icons-gtk;
      name = "oomox-gruvbox-dark";
    };
    theme = {
      package = pkgs.orchis-theme-gruvbox;
      name = "Orchis-Green-Dark";
    };
    gtk4.theme = config.gtk.theme;
  };

  qt = {
    enable = true;
    # NOTE: gtk2 deprecated
    platformTheme.name = "gtk3";
    style.name = "gtk3";
  };
}

{pkgs, ...}: {
  programs.zsh = {
    enable = true;
    initContent = builtins.readFile ../../../config/.zshrc;
  };

  home.packages = [pkgs.starship];
  xdg.configFile."starship.toml".source = ../../../config/starship.toml;
}

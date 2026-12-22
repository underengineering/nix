{pkgs, ...}: {
  programs.git = {
    enable = true;
    lfs.enable = true;
    settings = {
      user = {
        name = "underengineering";
        email = "san4a852b@gmail.com";
      };
      core.sshCommand = "ssh-session";
    };
  };

  programs.delta = {
    enable = true;
    enableGitIntegration = true;
    options.syntax-theme = "gruvbox-dark";
  };

  home.packages = [pkgs.lazygit];
  xdg.configFile."lazygit/config.yml".source = ../../../config/lazygit.yml;
}

{pkgs, ...}: {
  programs.kitty = {
    enable = true;
    extraConfig = builtins.readFile ../../../config/kitty/kitty.conf;
  };

  xdg.configFile."kitty/ssh.conf".source = pkgs.replaceVars ../../../config/kitty/ssh.conf {
    bashrc = "${../../../config/kitty/.bashrc}";
    bashWrapper = "${../../../config/kitty/bash-wrapper}";
  };
}

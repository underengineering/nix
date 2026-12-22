{pkgs, ...}: {
  home.packages = [pkgs.gdb];
  xdg.configFile."gdb/gdbinit".source = ../../../config/.gdbinit;
}

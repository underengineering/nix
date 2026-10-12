{
  programs.quickshell = {
    enable = true;
    configs.default = ../../../../../config/quickshell;
    activeConfig = "default";
    systemd.enable = true;
  };
}

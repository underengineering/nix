{
  config,
  lib,
  ...
}: let
  inherit (lib) mkIf mkOption types;
  cfg = config.modules.applications.zsh;
in {
  options.modules.applications.zsh = {
    enable = mkOption {
      description = "Enable zsh";
      type = types.bool;
      default = true;
    };
    initContent = mkOption {
      description = "Extra commands that should be added to .zshrc.";
      type = types.lines;
      default = "";
    };
  };
  config = mkIf (cfg.enable) {
    programs.zsh = {
      enable = true;
      initContent = cfg.initContent;
    };
  };
}

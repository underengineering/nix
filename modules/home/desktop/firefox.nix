{inputs, ...}: let
  firefoxConfigPath = ".mozilla/firefox";
  mainProfileName = "main";
  extraUserJs = builtins.readFile ../../../config/firefox/user.js;
  extraUserChrome = builtins.readFile ../../../config/firefox/userChrome.css;
in {
  programs.firefox = {
    enable = true;
    configPath = firefoxConfigPath;
    profiles = {
      ${mainProfileName} = {
        extraConfig = (builtins.readFile "${inputs.arkenfox}/user.js") + extraUserJs;
      };
      clean = {
        id = 1;
        extraConfig = extraUserJs;
      };
    };
  };

  # Link ShyFox
  home.file = {
    "${firefoxConfigPath}/${mainProfileName}/chrome/userChrome.css".text = ''
      /* imports */
      @import url("ShyFox/shy-variables.css");
      @import url("ShyFox/shy-global.css");
      @import url("ShyFox/shy-sidebar.css");
      @import url("ShyFox/shy-toolbar.css");
      @import url("ShyFox/shy-navbar.css");
      @import url("ShyFox/shy-findbar.css");
      @import url("ShyFox/shy-controls.css");
      @import url("ShyFox/shy-compact.css");
      @import url("ShyFox/shy-icons.css");
      @import url("ShyFox/shy-floating-search.css");
      ${extraUserChrome}
    '';
    "${firefoxConfigPath}/${mainProfileName}/chrome/userContent.css".source = "${inputs.shyfox}/chrome/userContent.css";
    "${firefoxConfigPath}/${mainProfileName}/chrome/ShyFox" = {
      executable = false;
      recursive = true;
      source = "${inputs.shyfox}/chrome/ShyFox";
    };
    "${firefoxConfigPath}/${mainProfileName}/chrome/icons" = {
      executable = false;
      recursive = true;
      source = "${inputs.shyfox}/chrome/icons";
    };
  };
}

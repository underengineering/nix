{
  config,
  pkgs,
  ...
}: {
  xdg.configFile.nvim.source =
    config.lib.file.mkOutOfStoreSymlink "${config.my.flakePath}/config/nvim";

  programs.neovim = {
    enable = true;
    defaultEditor = true;
    package = pkgs.neovim;
    withRuby = false;
    withPython3 = false;
    sideloadInitLua = true;

    extraLuaPackages = luaPackages: [
      luaPackages.magick
    ];

    extraPackages = with pkgs; [
      # Plugin deps
      fastStdenv.cc
      fd
      imagemagick
      nodejs
      ripgrep
      tree-sitter

      # Markdown-preview
      yarn

      # Nix
      alejandra
      nil

      # Lua
      lua-language-server

      # Python
      basedpyright
      black
      ruff

      # C++ and C
      clang-tools

      # Golang
      golangci-lint
      golangci-lint-langserver
      gopls

      # Misc
      taplo
      yaml-language-server

      # Web
      prettier
      svelte-language-server
      tailwindcss-language-server
      typescript-language-server
      vscode-langservers-extracted
    ];
  };
}

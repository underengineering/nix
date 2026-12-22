{
  lib,
  pkgs,
  ...
}: let
  scripts = import ../../../pkgs/scripts.nix {inherit pkgs;};
in {
  imports = [
    ./gdb.nix
    ./git.nix
    ./neovim.nix
    ./shell.nix
    ./tmux.nix
    ./wireplumber.nix
  ];

  # Manage bash with home-manager
  programs.bash.enable = true;

  programs.direnv = {
    enable = true;
    nix-direnv.enable = true;
  };

  services.syncthing.enable = true;
  systemd.user.services.syncthing.Install.WantedBy = lib.mkForce [];

  home.packages =
    (with pkgs; [
      # Media tools
      ffmpeg

      # Network tools
      duplicacy
      rsync
      sshfs
      wireguard-tools

      # CLI tools
      ast-grep
      binutils
      btop
      distrobox
      duf
      dust
      eza
      file
      fzf-runner
      gost
      jq
      p7zip
      ripgrep
      tesseract
      unar
      unzip
      zip
      zstd

      # Various interpreters
      luajit
      nodejs
      pnpm
      python3
    ])
    ++ scripts.cli;
}

{
  config,
  inputs,
  lib,
  pkgs,
  ...
}: {
  imports = [
    ./home-manager.nix
    ./pam.nix
    ./users.nix
    ../../modules/nixos/blocky.nix
    ../../modules/nixos/gaming.nix
    ../../modules/nixos/keyd.nix
    ../../modules/nixos/pipewire.nix
    ../../modules/nixos/virtualisation.nix
  ];

  nixpkgs = {
    hostPlatform = lib.mkDefault "x86_64-linux";
    overlays = [inputs.self.overlays.default];
    config.allowUnfree = true;
  };

  hardware.enableRedistributableFirmware = true;

  boot = {
    kernelPackages = lib.mkDefault pkgs.linuxPackages_latest;
    loader = {
      systemd-boot.enable = true;
      efi = {
        canTouchEfiVariables = true;
        efiSysMountPoint = "/boot";
      };
    };
    tmp = {
      useTmpfs = true;
      tmpfsSize = "75%";
    };
  };

  zramSwap = {
    enable = true;
    algorithm = "zstd";
    memoryPercent = 50;
  };

  systemd = {
    settings.Manager.DefaultTimeoutStopSec = "15s";
    user.settings.Manager.DefaultTimeoutStopSec = "15s";
    network.wait-online.enable = false;
  };

  networking = {
    networkmanager.enable = true;
    useDHCP = false;
  };

  services = {
    timesyncd.enable = false;
    chrony.enable = true;
    fstrim = {
      enable = true;
      interval = "weekly";
    };
  };

  time.timeZone = "Europe/Moscow";

  programs = {
    dconf.enable = true;
    nh = {
      enable = true;
      flake = "/home/mika/.config/nix";
    };
    nix-ld.enable = true;
    ssh.startAgent = true;
    throne = {
      enable = true;
      tunMode.enable = true;
    };
    wireshark.enable = true;
    zsh.enable = true;
  };

  environment.systemPackages = with pkgs; [
    config.boot.kernelPackages.cpupower
    fzf
    nmap
    vim
  ];

  nix = {
    settings = {
      experimental-features = ["flakes" "nix-command"];
      substituters = [
        "https://cache.nixos.org"
        "https://nix-community.cachix.org"
      ];
      trusted-public-keys = [
        "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY="
        "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
      ];
    };
    registry.nixpkgs.flake = inputs.nixpkgs;
    nixPath = [
      "nixpkgs=/etc/channels/nixpkgs"
      "nixos-config=/etc/nixos/configuration.nix"
      "/nix/var/nix/profiles/per-user/root/channels"
    ];
  };
  environment.etc."channels/nixpkgs".source = inputs.nixpkgs.outPath;

  system.stateVersion = "23.05";
}

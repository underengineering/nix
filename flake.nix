{
  description = "My system configuration";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    fzf-runner = {
      url = "github:underengineering/fzf-runner";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    neovim-nightly-overlay = {
      url = "github:nix-community/neovim-nightly-overlay";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    arkenfox = {
      url = "github:arkenfox/user.js";
      flake = false;
    };

    shyfox = {
      url = "github:underengineering/ShyFox";
      flake = false;
    };
  };

  outputs = {
    self,
    nixpkgs,
    ...
  } @ inputs: let
    system = "x86_64-linux";
    pkgs = nixpkgs.legacyPackages.${system};

    mkHost = hostPath:
      nixpkgs.lib.nixosSystem {
        specialArgs = {inherit inputs;};
        modules = [hostPath];
      };
  in {
    overlays.default = import ./overlays {inherit inputs;};

    nixosConfigurations = {
      lenowo = mkHost ./hosts/lenowo;
      pc = mkHost ./hosts/pc;
    };

    formatter.${system} = pkgs.alejandra;

    checks.${system} = {
      formatting = pkgs.runCommand "check-formatting" {nativeBuildInputs = [pkgs.alejandra];} ''
        alejandra --check ${self} && touch $out
      '';
      statix = pkgs.runCommand "check-statix" {nativeBuildInputs = [pkgs.statix];} ''
        statix check ${self} && touch $out
      '';
      deadnix = pkgs.runCommand "check-deadnix" {nativeBuildInputs = [pkgs.deadnix];} ''
        deadnix --fail ${self} && touch $out
      '';
    };
  };
}

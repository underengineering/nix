{inputs}: let
  kernelOverlay = import ./kernel.nix;

  customOverlay = final: prev: {
    fzf-runner = inputs.fzf-runner.packages.${final.stdenv.hostPlatform.system}.default;
    neovim = inputs.neovim-nightly-overlay.packages.${final.stdenv.hostPlatform.system}.default;

    # Cursor names must be without spaces to be parsed correctly
    capitaine-cursors-themed = prev.capitaine-cursors-themed.overrideAttrs ({
      preInstall ? "",
      ...
    }: {
      preInstall =
        preInstall
        + ''
          for src in *; do
            dst=$(echo "$src" | tr " " "-")
            mv "./$src" "$dst"
          done
        '';
    });

    orchis-theme-gruvbox = prev.orchis-theme.overrideAttrs (_old: {
      tweaks = ["black" "primary"];
      patches = [../patches/nixpkgs/orchis-theme.patch];
    });
  };
in
  inputs.nixpkgs.lib.composeManyExtensions [
    kernelOverlay
    customOverlay
  ]

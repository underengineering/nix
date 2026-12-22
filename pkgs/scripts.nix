{pkgs}: let
  mkShellScript = name: runtimeInputs:
    pkgs.writeShellApplication {
      inherit name runtimeInputs;
      text = builtins.readFile ../scripts/bin/${name};
    };
in {
  cli = [
    (mkShellScript "ssh-session" [pkgs.openssh])
    (pkgs.writers.writePython3Bin "mountram" {doCheck = false;} (builtins.readFile ../scripts/bin/mountram))
  ];

  wayland = [
    (mkShellScript "backlightctl" [pkgs.brightnessctl pkgs.libnotify])
    (mkShellScript "lock" [pkgs.swaylock-effects])
    (mkShellScript "record" [pkgs.wf-recorder])
    (mkShellScript "steam" [pkgs.flatpak])
    (mkShellScript "volumectl" [pkgs.wireplumber pkgs.gnused pkgs.gawk pkgs.libnotify])
  ];
}

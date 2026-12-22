{
  lib,
  osConfig ? {},
  ...
}: {
  xdg.configFile."wireplumber/wireplumber.conf.d/51-bluetooth-codecs.conf" =
    lib.mkIf (osConfig.hardware.bluetooth.enable or false) {
      source = ../../../config/wireplumber/51-bluetooth-codecs.conf;
    };
}

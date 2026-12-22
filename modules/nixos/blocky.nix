{
  lib,
  pkgs,
  ...
}: let
  configFile = ../../config/blocky.yaml;
in {
  systemd.services.blocky = {
    description = "A DNS proxy and ad-blocker for the local network";
    wants = [
      "network-online.target"
      "nss-lookup.target"
    ];
    before = [
      "nss-lookup.target"
    ];
    wantedBy = ["multi-user.target"];

    serviceConfig = {
      AmbientCapabilities = ["CAP_NET_BIND_SERVICE"];
      CacheDirectory = "blocky";
      CapabilityBoundingSet = ["CAP_NET_BIND_SERVICE"];
      DynamicUser = true;
      ExecStart = "${lib.getExe pkgs.blocky} --config ${configFile}";
      LockPersonality = true;
      LogsDirectory = "blocky";
      MemoryDenyWriteExecute = true;
      NoNewPrivileges = true;
      NonBlocking = true;
      PrivateDevices = true;
      ProtectClock = true;
      ProtectControlGroups = true;
      ProtectHome = true;
      ProtectHostname = true;
      ProtectKernelLogs = true;
      ProtectKernelModules = true;
      ProtectKernelTunables = true;
      ProtectSystem = "strict";
      Restart = "on-failure";
      RestrictAddressFamilies = [
        "AF_INET"
        "AF_INET6"
      ];
      RestrictNamespaces = true;
      RestrictRealtime = true;
      RuntimeDirectory = "blocky";
      StateDirectory = "blocky";
      SystemCallArchitectures = "native";
      SystemCallFilter = [
        "@system-service"
        "@chown"
        "~@aio"
        "~@keyring"
        "~@memlock"
        "~@setuid"
        "~@timer"
      ];
    };
  };

  system.checks = [
    (pkgs.runCommand "check-blocky-config" {} ''
      ${lib.getExe pkgs.blocky} --config ${configFile} validate && touch $out
    '')
  ];

  networking.nameservers = ["127.0.0.1"];
}

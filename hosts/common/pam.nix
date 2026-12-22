{
  security.pam = {
    services.swaylock.text = "auth include login";
    loginLimits = [
      {
        domain = "*";
        item = "memlock";
        type = "-";
        value = "8388608";
      }
      {
        domain = "@wheel";
        item = "nofile";
        type = "soft";
        value = "524288";
      }
      {
        domain = "@wheel";
        item = "nofile";
        type = "hard";
        value = "524288";
      }
    ];
  };
}

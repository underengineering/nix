{pkgs, ...}: {
  users.users.mika = {
    isNormalUser = true;
    uid = 1000;
    extraGroups = [
      "audio"
      "libvirtd"
      "video"
      "wheel"
      "wireshark"
    ];
    shell = pkgs.zsh;
  };
}

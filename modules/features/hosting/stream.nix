{
  flake.nixosModules.stream-host = {
    services.sunshine = {
      enable = true;
      autoStart = true;
      capSysAdmin = true;
    };

    networking.firewall.interfaces.tailscale0 = {
      allowedTCPPorts = [
        47984 # -5
        47989 # 0
        47990 # 1
        48010 # 21
      ];

      allowedUDPPorts = [
        47998 # 9
        47999 # 10
        48000 # 11
        48002 # 13
        48010 # 21
      ];
    };
  };

  flake.nixosModules.stream-client = {
    programs.moonlight-qt = {
      enable = true;
      capSysNice = true;
    };
  };
}

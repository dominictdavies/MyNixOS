{
  flake.nixosModules.rdp = {
    services = {
      xrdp = {
        enable = true;
        defaultWindowManager = "xfce4-session";
      };

      xserver = {
        enable = true;
        desktopManager.xfce.enable = true;
      };
    };

    networking.firewall.interfaces.tailscale0.allowedTCPPorts = [ 3389 ];
  };
}

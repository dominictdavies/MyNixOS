{ my, ... }:
{
  flake.nixosModules.tailscale.services.tailscale = {
    enable = true;
    extraSetFlags = [
      "--operator=${my.username}"
      "--ssh=false"
    ];
  };
}

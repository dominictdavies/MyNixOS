{
  flake.nixosModules.vps = {
    # Override the mkDefault (/dev/nvme0n1)
    disko.devices.disk.main.device = "/dev/vda";

    # The VPS's public network interface
    networking.nat.externalInterface = "ens3";
  };
}

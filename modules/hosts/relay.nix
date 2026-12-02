{
  inputs,
  my,
  self,
  ...
}:
{
  flake.nixosConfigurations.${my.hosts.relay.name} = inputs.nixpkgs.lib.nixosSystem {
    modules = [
      {
        networking.hostName = my.hosts.relay.name;
        imports = with self.nixosModules; [
          common
          disko-unencrypted
          qemu-guest
          tailscale
        ];

        # Override the mkDefault (/dev/nvme0n1)
        disko.devices.disk.main.device = "/dev/vda";

        # Do not modify! (https://nixos.org/manual/nixos/stable/options#opt-system.stateVersion)
        system.stateVersion = "25.11";
      }
    ];
  };
}

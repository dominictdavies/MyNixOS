{
  flake.nixosModules.virtualisation = { pkgs, ... }: {
    virtualisation.libvirtd = {
      enable = true;
      qemu.package = pkgs.qemu_kvm;
    };
  };
}

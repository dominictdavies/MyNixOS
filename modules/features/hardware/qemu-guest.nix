{
  flake.nixosModules.qemu-guest = { modulesPath, ... }: {
    imports = [
      # Virtio drivers for the disk and network of a QEMU/KVM virtual machine, such as a VPS
      (modulesPath + "/profiles/qemu-guest.nix")
    ];
  };
}

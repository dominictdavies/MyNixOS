{
  flake.nixosModules.virtualisation = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      virt-manager
    ];

    virtualisation.libvirtd = {
      enable = true;
      qemu.package = pkgs.qemu_kvm;
    };
  };
}

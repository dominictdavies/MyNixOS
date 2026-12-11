{
  flake.nixosModules.graphics = { pkgs, ... }: {
    # AMD GPU (https://wiki.nixos.org/wiki/AMD_GPU)
    hardware.graphics = {
      enable = true;
      enable32Bit = true;
    };

    environment.systemPackages = with pkgs; [ nvtop ];

    systemd.tmpfiles.rules = [
      "L+ /opt/amdgpu/share/libdrm/amdgpu.ids - - - - ${pkgs.libdrm}/share/libdrm/amdgpu.ids"
    ];
  };
}

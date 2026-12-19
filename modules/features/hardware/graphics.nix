{
  flake.nixosModules.graphics = { pkgs, ... }: {
    # AMD GPU (https://wiki.nixos.org/wiki/AMD_GPU)
    # NVIDIA (https://wiki.nixos.org/wiki/NVIDIA)
    services.xserver.videoDrivers = [ "nvidia" ];
    hardware = {
      nvidia.open = true;
      graphics = {
        enable = true;
        enable32Bit = true;
      };
    };

    environment.systemPackages = with pkgs; [ nvtop ];

    systemd.tmpfiles.rules = [
      "L+ /opt/amdgpu/share/libdrm/amdgpu.ids - - - - ${pkgs.libdrm}/share/libdrm/amdgpu.ids"
    ];
  };
}

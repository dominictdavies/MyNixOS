{
  flake.nixosModules.graphics = { pkgs, ... }: {
    # AMD GPU (https://wiki.nixos.org/wiki/AMD_GPU)
    # NVIDIA (https://wiki.nixos.org/wiki/NVIDIA)
    hardware = {
      nvidia.open = true;
      nvidia-container-toolkit.enable = true;
      graphics = {
        enable = true;
        enable32Bit = true;
      };
    };

    services.xserver.videoDrivers = [ "nvidia" ];

    virtualisation.podman = {
      enable = true;
      dockerCompat = true;
      defaultNetwork.settings.dns_enabled = true;
    };

    environment = {
      etc."containers/registries.conf".text = ''
        unqualified-search-registries = ["docker.io"]
      '';
      systemPackages = with pkgs; [ nvtop ];
    };

    systemd.tmpfiles.rules = [
      "L+ /opt/amdgpu/share/libdrm/amdgpu.ids - - - - ${pkgs.libdrm}/share/libdrm/amdgpu.ids"
    ];
  };
}

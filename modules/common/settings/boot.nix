{
  flake.nixosModules.common = { config, pkgs, ... }: {
    boot = {
      kernelPackages = pkgs.linuxPackages_latest;
      loader = {
        timeout = 2;
        efi.canTouchEfiVariables = true;

        limine = {
          enable = true;
          maxGenerations = 10;

          # Also install Limine at the firmware's fallback path
          extraInstallCommands = ''
            ${pkgs.coreutils}/bin/install -D ${config.boot.loader.efi.efiSysMountPoint}/EFI/limine/BOOTX64.EFI \
              ${config.boot.loader.efi.efiSysMountPoint}/EFI/BOOT/BOOTX64.EFI
          '';
        };
      };
    };
  };
}

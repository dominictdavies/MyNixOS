{
  flake.nixosModules.gaming = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [ prismlauncher ];

    programs = {
      steam.enable = true;

      bash.shellAliases = {
        deltarune = "steam steam://rungameid/1671210 && exit";
      };
    };

    hardware.steam-hardware.enable = true;
  };
}

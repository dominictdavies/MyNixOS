{
  flake.nixosModules.steam = { pkgs, ... }: {
    # SteamCMD (https://developer.valvesoftware.com/wiki/SteamCMD)
    environment.systemPackages = with pkgs; [ steamcmd ];

    # Steam (https://wiki.nixos.org/wiki/Steam)
    programs = {
      steam.enable = true;

      bash.shellAliases = {
        deltarune = "steam steam://rungameid/1671210 && exit";
      };
    };

    hardware.steam-hardware.enable = true;
  };
}

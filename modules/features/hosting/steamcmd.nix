# SteamCMD (https://developer.valvesoftware.com/wiki/SteamCMD)
{
  flake.nixosModules.steamcmd = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [ steamcmd ];
  };
}

{ my, ... }:
let
  unfreePackages = [
    "nvidia-settings"
    "nvidia-x11"
    "steam"
    "steamcmd"
    "steam-unwrapped"
  ];
in
{
  flake.nixosModules.common = { lib, ... }: {
    nix = {
      channel.enable = false;
      nixPath = [ "nixpkgs=flake:nixpkgs" ];
      settings = {
        auto-optimise-store = true;
        experimental-features = [
          "flakes"
          "nix-command"
        ];
        trusted-users = [ my.username ];
      };
    };

    nixpkgs.config.allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) unfreePackages;
  };
}

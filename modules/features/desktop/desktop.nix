{ my, self, ... }:
{
  flake.nixosModules.desktop = { pkgs, ... }: {
    imports = with self.nixosModules; [
      gnome-apps
      kitty
      niri
      steam-frame
      stream-client
      stream-host
    ];

    environment = {
      systemPackages = with pkgs; [
        # Icon Theme
        papirus-icon-theme

        # Local LLM Runtime
        llama-cpp-rocm

        # Mail (App)
        protonmail-desktop

        # VPN (App)
        proton-vpn

        # Flashcards (App)
        anki

        # Password Manager (App)
        bitwarden-desktop

        # Beat Saber Modder (App)
        bs-manager

        # Multi-View Stereo Pipeline
        colmap

        # Audio Effects (App)
        easyeffects

        # File Manager (CLI)
        f2

        # Screen Recorder
        gpu-screen-recorder

        # Notes (App)
        joplin-desktop

        # Theme Chooser (App)
        lxappearance

        # Torrenter (App)
        qbittorrent

        # Android Mirroring
        scrcpy

        # Productivity Tracker (App)
        super-productivity

        # File Uncompressor
        unzip

        # Media Player (App)
        vlc

        # File Compressor
        zip

        # Web Browser (App)
        firefox

        # Video Streaming (App)
        jellyfin-mpv-shim

        # Audio Streaming (App)
        finamp

        # Minecraft Launcher (App)
        prismlauncher

        # Communication (App)
        vesktop
      ];

      # Make apps try to use Wayland
      sessionVariables.NIXOS_OZONE_WL = 1;
    };

    xdg = {
      icons.fallbackCursorThemes = [ "black" ];

      mime.defaultApplications = {
        "audio/flac" = "vlc.desktop";
        "audio/mp4" = "vlc.desktop";
        "audio/mpeg" = "vlc.desktop";
        "audio/ogg" = "vlc.desktop";
        "audio/wav" = "vlc.desktop";

        "video/mp4" = "vlc.desktop";
        "video/webm" = "vlc.desktop";
        "video/quicktime" = "vlc.desktop";
        "video/x-matroska" = "vlc.desktop";
        "video/x-msvideo" = "vlc.desktop";
      };
    };

    hardware.bluetooth.enable = true;

    services = {
      gnome.gnome-keyring.enable = true;
      power-profiles-daemon.enable = true;
      upower.enable = true;
    };

    security = {
      polkit.enable = true;

      # Realtime scheduling for PipeWire
      rtkit.enable = true;
    };

    programs = {
      seahorse.enable = true;

      dconf.profiles.user.databases = [
        {
          settings."org/gnome/desktop/interface" = {
            color-scheme = "prefer-dark";
            icon-theme = "Papirus-Dark";
          };
        }
      ];

      bash = {
        interactiveShellInit = ''
          rename-show() { f2 -f '.*?(S\d+E\d+).*(\.\w+)$' -r "$1 \$1\$2" -i "''${@:2}"; }
        '';
        shellAliases = {
          open = "xdg-open";
          help-cards = "open ${my.repoRoot}/assets/information/card_functionality.png";
          help-keyboard = "open ${my.repoRoot}/assets/information/keyboard_layout.png";
          help-latex = "open ${my.repoRoot}/assets/information/latex_symbols.pdf";
        };
      };

      gpu-screen-recorder = {
        enable = true;
        ui.enable = true;
      };
    };
  };
}

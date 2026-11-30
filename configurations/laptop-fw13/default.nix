#----------------------------------------------------------------                     
#    ____                                   __     _______
#   / __/______ ___ _  ___ _    _____  ____/ /__  <  /_  /
#  / _// __/ _ `/  ' \/ -_) |/|/ / _ \/ __/  '_/  / //_ < 
# /_/ /_/  \_,_/_/_/_/\__/|__,__/\___/_/ /_/\_\  /_/____/ 
#                                                        
#----------------------------------------------------------------
#  License : MIT
#  Author  : Nikolay Bushilo 
#  URL     : COMING SOON 
#  Info    : My personal laptop config
#----------------------------------------------------------------
#  Index:
#   1. Flake Stuff..............................................
#   2. Host Configuration.......................................
#     2.1 Sops..................................................
#     2.2 Networking............................................
#     2.3 System Packages.......................................
#     2.4 Services..............................................
#     2.5 Misc..................................................
#   3. Home-manager Configuration...............................
#     3.1 Home-manager Packages.................................
#     3.2 Programs..............................................
#     3.3 Services..............................................
#     3.4 Misc..................................................
#----------------------------------------------------------------

#----------------------------------------------------------------
# 1. Flake Stuff
#----------------------------------------------------------------


{
    inputs,
    outputs,
    lib,
    config,
    pkgs,
    nix-colors,
    ...
}: 
{
    imports = [
        inputs.hardware.nixosModules.framework-13-7040-amd
        ./hardware-configuration.nix

        # Enable home-manager as a NixOS module
        inputs.home-manager.nixosModules.home-manager

        inputs.sops-nix.nixosModules.sops


        # Users
        ../../users/niko

        # Features
        ../../features/groups/wayland_desktop
        ../../features/groups/cli
        # ../../features/github
        ../../features/firefox
        ../../features/fonts
        ../../features/bitwarden
        ../../features/dolphin
        ../../features/freecad
        ../../features/gimp
        ../../features/grimblast
        ../../features/gwenview
        ../../features/imv
        ../../features/inkscape
        ../../features/kitty
        ../../features/krita
        ../../features/obsidian
        ../../features/orca-slicer
        ../../features/prusa-slicer
        ../../features/prismlauncher
        ../../features/rofi
        ../../features/steam
        ../../features/cyber-tools
        ../../features/nvf

    ];

    nixpkgs = {
        overlays = [
            # Add overlays your own flake exports (from overlays and pkgs dir):
            outputs.overlays.additions
            outputs.overlays.modifications
            outputs.overlays.unstable-packages

            # You can also add overlays exported from other flakes:
            # neovim-nightly-overlay.overlays.default
        ];
        config = {
            allowUnfree = true;
            permittedInsecurePackages = [
                "electron-42.11.18"
            ];
        };
    };

    nix = let
        flakeInputs = lib.filterAttrs (_: lib.isType "flake") inputs;
    in {
        settings = {
            # Enable flakes and new 'nix' command
            experimental-features = [ "nix-command" "flakes" ];
        };

        channel.enable = false;
  };

#----------------------------------------------------------------
# 2. Host Configuration
#----------------------------------------------------------------

# 2.1 Sops
    sops = {
        defaultSopsFile = ./secrets.yaml;
        age.sshKeyPaths = [ "/etc/ssh/ssh_host_ed25519_key" ];
        secrets.laptop_secret = {};
    };
    
# 2.2 Networking
    networking = {
        networkmanager = {
            enable = true;
            wifi.powersave = false;
        };

        hostName = "laptop-fw13";

        firewall.allowedTCPPorts = [ 44444 ];
    };

# 2.3 System Packages
    environment.systemPackages = with pkgs; [
    ];

# 2.4 Services

    # Enable CUPS to print documents.
    services.printing = {
        enable = true;
        drivers = [ pkgs.brlaser ];
    };

    # Gnome Keyring   
    services.gnome.gnome-keyring.enable = true;

    # services.getty = {
    #     autologinUser = "niko";
    #     autologinOnce = true;
    # };

    # Enable sound with pipewire.
    services.pulseaudio.enable = false;
    security.rtkit.enable = true;

    services.pipewire = {
        enable = true;
        alsa.enable = true;
        alsa.support32Bit = true;
        pulse.enable = true;
    };
    # Ly Display Manager
    #services.displayManager.ly = {
    #  enable = false;
    #  x11Support = false;
    #};

    # services.xserver.xkbOptions = "caps:swapescape";

    services.keyd = {
        enable = true;

        keyboards = {
            default = {
                ids = [ "*" ];  # apply to all keyboards

                settings = {
                    main = {
                        capslock = "esc";
                        esc = "capslock";
                        rightalt = "compose";
                    };
                };
            };
        };
    };

    systemd.services.keyd.serviceConfig.NoNewPrivileges = lib.mkForce false;
    systemd.services.keyd.serviceConfig.CapabilityBoundingSet = lib.mkForce [
       "CAP_SETGID"
       "CAP_SETUID"
       "CAP_SYS_ADMIN"
       "CAP_SYS_NICE"
       "CAP_IPC_LOCK"
    ];

    # For Mullvad vpn
    # services.resolved.enable = true;
    # services.mullvad-vpn.enable = true;

    # IOS Specifics
    services.usbmuxd = {
        enable = true;
        package = pkgs.usbmuxd2;
    };

    # Scanner
    services.udev.extraRules = ''
        SUBSYSTEM=="usb", ATTR{idVendor}=="04f9", ATTR{idProduct}=="041f", MODE="0660", GROUP="scanner"
    '';


# 2.5 Misc

    # Set your time zone.
    time.timeZone = "Europe/Paris";

    # Select internationalisation properties.
    i18n = {
        defaultLocale = "en_US.UTF-8";

        extraLocaleSettings = {
            LC_ADDRESS = "fr_FR.UTF-8";
            LC_IDENTIFICATION = "fr_FR.UTF-8";
            LC_MEASUREMENT = "fr_FR.UTF-8";
            LC_MONETARY = "fr_FR.UTF-8";
            LC_NAME = "fr_FR.UTF-8";
            LC_NUMERIC = "fr_FR.UTF-8";
            LC_PAPER = "fr_FR.UTF-8";
            LC_TELEPHONE = "fr_FR.UTF-8";
            LC_TIME = "fr_FR.UTF-8";
        };
    };

    boot.extraModprobeConfig = ''
    options mt7921e disable_ps=1
    '';



    # Enable Polkit Agent
    security = {
        polkit.enable = true;
        pam.services.login.enableGnomeKeyring = true;
    };
  
    hardware = {
        # enables support for SANE scanners
        sane.enable = true; 
        sane.brscan4.enable = true;

        bluetooth = {
            enable = true;
            powerOnBoot = true;
            settings = {
                General= {
                    Experimental = true;
                    FasConnectable = true;
                };
    # services.resolved.enable = true;
    # services.mullvad-vpn.enable = true;
                Policy = {
                    AutoEnable = true;
                };
            };
        };
    };

    users.groups.keyd = {};

    # Docker for penpot
    virtualisation.docker = {
        enable = true;
    };

    # Do not change!
    system.stateVersion = "23.05";

#----------------------------------------------------------------
# 3. Home-manager Configuration
#----------------------------------------------------------------

    home-manager.useGlobalPkgs = true;

    home-manager.users.niko = {config, ...}: 
    {
        imports = [ 
            inputs.nix-colors.homeManagerModules.default 
            inputs.nvf.homeModules.nvf 
        ];


# 3.1 Home-manager Packages

        home.packages = with pkgs; [
            file
            appimage-run
            gcr_4 # For Gnome keyRing
            hyprpolkitagent
            unzip
            wl-clipboard
            wev
            brlaser
            ghostscript
            sops
            gamescope
            vintagestory
            openmw
            bluetuith
            cloudflared
            protonup-qt
            libreoffice
            penpot-desktop
            hyprshutdown

            # IOS
            libimobiledevice
            ifuse

            # Scanning tools
            sane-backends
            simple-scan
        ];

# 3.2 Programs

        programs.chromium.enable = true;

        programs.gpg = {
            enable = true;
        };

        programs.gh = {
            enable = true;
        };

# 3.3 Services

        services.gpg-agent = {
            enable = true;
            enableZshIntegration = true;
            enableExtraSocket = true;
            enableSshSupport = true;
            pinentry.package = pkgs.pinentry-curses;
        };

        services.hyprpaper = {
            enable = true;
            settings = {
                ipc = "on";
                splash = false;
                preload = [
                    "~/Pictures/Artworks/My_Paintings/A_cloudy_day_at_sea.jpeg"
                    "~/Pictures/blue_wallpaper.jpg"
                    "~/Pictures/catfish.jpg"
                ];
                wallpaper = [
                    {
                    monitor = "";
                    path = "~/Pictures/catfish.jpg";
                    fit_mode = "fill";
                    }
                ];
            };
        };

        services.playerctld = {
            enable = true;
        };

        services.dunst = {
            enable = true;
        };

# 3.4 Misc

        # System colorscheme
        colorScheme = inputs.nix-colors.colorSchemes.windows-95;
  
        # Swap caps_lock and escape "caps:swapescape"
        home.keyboard = {
            layout = "us";
            variant = "altgr-intl";
            # options = [ "compose:ralt" ]; 
        };


        # Mouse cursor
        home.pointerCursor = {
            enable = true;
            gtk.enable = true;
            x11.enable = true;
            hyprcursor.enable = true;

            package = pkgs.banana-cursor;
            name = "Banana";
            size = 24;
        };


        # Nicely reload system units when changing configs
        systemd.user.startServices = "sd-switch";

        # Do not change!
        home.stateVersion = "25.05";
    };

}

{
  config,
  lib,
  pkgs,
  isWSL,
  ...
}:

{
  imports = [
    ./hardware-configuration.nix
    ../../common/configuration.nix
  ];

  boot = {
    loader = {
      systemd-boot.enable = true;
      efi.canTouchEfiVariables = true;
    };
    extraModprobeConfig = ''
      options iwlwifi power_save=0
      options iwlmvm power_scheme=1
      options iwlwifi bt_coex_active=0
    '';
  };

  services.seatd.enable = true;
  security.pam.services.swaylock = { };

  hardware.graphics = {
    enable = true;
    extraPackages = with pkgs; [
      intel-media-driver
      nvidia-vaapi-driver
    ];
  };

  powerManagement.enable = true;

  # Networking
  networking = {
    hostName = "Scorpius";
    networkmanager = {
      enable = true;
      wifi.powersave = false;
      unmanaged = [ "interface-name:wlp0s20f3" ];
      ensureProfiles.profiles = {
        "Universe" = {
          connection = {
            id = "Universe";
            type = "wifi";
            interface-name = "wlp6s0f0";
            autoconnect = true;
          };
          wifi = {
            ssid = "Universe";
            mode = "infrastructure";
            band = "a";
            powersave = 2;
          };
        };
      };
    };
  };

  # Printing (CUPS)
  services.printing = {
    enable = true;
    drivers = [ pkgs.samsung-unified-linux-driver ];
  };
  hardware.printers = {
    ensurePrinters = [
      {
        name = "SCX-472x_Series";
        description = "SCX-472x_Series";
        location = "2nd floor";
        deviceUri = "socket://192.168.1.115:9100";
        model = "samsung/SCX-472x.ppd";
        ppdOptions = {
          PageSize = "Letter";
        };
      }
    ];
  };

  # Audio
  services.pipewire = {
    enable = true;
    pulse.enable = true;
  };

  # Bluetooth
  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
  };
  services.blueman.enable = true;

  # Default browser
  programs.firefox.enable = true;

  # Display/xserver
  services.xserver.enable = true;
  services.xserver.videoDrivers = [ "nvidia" ];

  virtualisation.virtualbox.host = {
    enable = true;
    # enableExtensionPack = true;
  };
  users.extraGroups.vboxusers.members = [ "cyrus" ];

  hardware = {
    nvidia-container-toolkit.enable = true;
    nvidia = {
      modesetting.enable = true;
      powerManagement.enable = true;
      open = true;
      nvidiaSettings = true;
      datacenter.enable = false;
      package = config.boot.kernelPackages.nvidiaPackages.stable;
      # Can also set up NVIDIA PRIME (offloading, intense applications only to the GPU)
    };
  };

  services.greetd = {
    enable = true;
    settings = {
      default_session = {
        command = "${pkgs.tuigreet}/bin/tuigreet --time --cmd 'sway --unsupported-gpu'";
        user = "cyrus";
      };
    };
  };

  systemd.services.greetd = {
    serviceConfig = {
      Type = "idle";
      TTYPath = "/dev/tty1";
      TTYReset = true;
      TTYVHangup = true;
      TTYVTDisallocate = true;
      StandardInput = "tty";
      StandardOutput = "tty";
      StandardError = "journal";
    };
  };

  environment.variables = {
    WLR_RENDERER = "vulkan";
    WLR_NO_HARDWARE_CURSORS = 1;
    XWAYLAND_NO_GLAMOR = 1;
    GBM_BACKEND = "nvidia-drm";
    __GLX_VENDOR_LIBRARY_NAME = "nvidia";
    XDG_CURRENT_DESKTOP = "sway";
  };

  environment.systemPackages = with pkgs; [
    libreoffice
    xcursor-themes
  ];
}

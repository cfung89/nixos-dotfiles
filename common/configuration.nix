{
  config,
  lib,
  pkgs,
  isWSL,
  ...
}:

{
  nixpkgs.config.allowUnfree = true;

  security.polkit.enable = true;
  programs.dconf.enable = true;
  services.dbus.enable = true;
  programs.nix-ld.enable = true;

  time.timeZone = "America/Montreal";

  # User
  users.users.cyrus = {
    isNormalUser = true;
    extraGroups = [
      "wheel"
      "networkmanager"
      "video"
      "input"
      "seat"
      "docker"
      "podman"
      "dialout"
      "plugdev"
    ];
    subUidRanges = [
      {
        startUid = 100000;
        count = 65536;
      }
    ];
    subGidRanges = [
      {
        startGid = 100000;
        count = 65536;
      }
    ];
  };

  # Man
  documentation.man = {
    enable = true;
    cache.enable = true;
  };

  # SSH
  services.openssh.enable = true;
  programs.ssh = {
    startAgent = true;
    extraConfig = ''
      AddKeysToAgent yes
    '';
  };

  # Display manager
  services.xserver.displayManager.lightdm.enable = false;
  services.displayManager.sddm.enable = false;
  systemd.services.display-manager.enable = false;

  environment.variables = {
    XCURSOR_THEME = "Adwaita";
    XCURSOR_SIZE = "24";
  };

  # Docker
  virtualisation.docker.enable = true;
  virtualisation.podman.enable = true;

  # Grant non-root access to certain packages
  services.udev.packages = [
    pkgs.openocd
    pkgs.stlink
  ];

  environment.systemPackages = with pkgs; [
    vim
    foot
    wget
    adwaita-icon-theme
    man-pages
    man-pages-posix
    tree
    zip
    unzip
  ];

  fonts = {
    packages = with pkgs; [
      font-awesome
      noto-fonts
      noto-fonts-cjk-sans
      noto-fonts-color-emoji
      dejavu_fonts
      nerd-fonts.symbols-only
    ];
    fontconfig = {
      defaultFonts.emoji = [ "Noto Color Emoji" ];
      enable = true;
    };
  };

  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  system.stateVersion = "26.05";
}

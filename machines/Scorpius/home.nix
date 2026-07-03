{ pkgs, ... }:

{
  imports = [
    ../../common/home.nix
    ../../modules/sway.nix
    ../../modules/swaylock.nix
    ../../modules/swayidle.nix
  ];

  home.packages = [
    pkgs.discord
    pkgs.ghostty
    pkgs.grim
    pkgs.obsidian
    pkgs.signal-desktop
    pkgs.slurp
    pkgs.rofi-wayland
    pkgs.rofi-calc
    pkgs.libqalculate
    pkgs.zathura
  ];

  programs.chromium = {
    enable = true;
    package = pkgs.brave;
    extensions = [ ];
    commandLineArgs = [
      "--enable-features=UseOzonePlatform"
      "--ozone-platform=wayland"
      "--disable-features=WaylandWpColorManagerV1"
      "--ignore-gpu-blocklist"
      "--enable-gpu-rasterization"
      "--enable-zero-copy"
      "--enable-features=AcceleratedVideoDecodeLinuxGL,AcceleratedVideoDecodeLinuxZeroCopyGL,AcceleratedVideoEncoder"
    ];
  };

  home.sessionVariables = {
    LIBVA_DRIVER_NAME = "iHD";
  };

  home.shellAliases = {
    ollama = "docker start ollama && docker exec -it ollama ollama run gemma4";
  };

  programs.waybar.enable = true;
}

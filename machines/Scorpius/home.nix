{ config, pkgs, ... }:

let
  dotfiles = "${config.home.homeDirectory}/nixos-dotfiles/config";
  create_symlink = path: config.lib.file.mkOutOfStoreSymlink path;
  configs = {
    opencode = "opencode";
  };
in
{
  imports = [
    ../../common/home.nix
    ../../modules/sway.nix
    ../../modules/swaylock.nix
    ../../modules/swayidle.nix
  ];

  home.packages = with pkgs; [
    discord
    ghostty
    grim
    obsidian
    opencode
    signal-desktop
    slack
    slurp
    rofi
    zathura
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
    ollama = "docker start ollama";
  };

  programs.waybar.enable = true;

  xdg.configFile = builtins.mapAttrs (name: subpath: {
    source = create_symlink "${dotfiles}/${subpath}";
    recursive = true;
  }) configs;
}

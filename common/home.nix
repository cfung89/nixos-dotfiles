{
  config,
  pkgs,
  isWSL,
  ...
}:

let
  dotfiles = "${config.home.homeDirectory}/nixos-dotfiles/config";
  create_symlink = path: config.lib.file.mkOutOfStoreSymlink path;
  configs = {
    claude = "claude";
    vim = "vim";
    nvim = "nvim";
    tms = "tms";
    tmux = "tmux";
    ghostty = "ghostty";
    waybar = "waybar";
    rofi = "rofi";
  };
  targetHost = if isWSL then "Perseus" else "Scorpius";
in
{
  imports = [
    ../modules/shell.nix
    ../modules/dev.nix
  ];
  _module.args = {
    create_symlink = create_symlink;
    dotfiles = dotfiles;
  };

  home.username = "cyrus";
  home.homeDirectory = "/home/cyrus";
  home.stateVersion = "26.05";

  home.sessionVariables = {
    LANG = "en_US.UTF-8";
    LC_CTYPE = "en_US.UTF-8";
    LC_ALL = "en_US.UTF-8";
    EDITOR = "nvim";
    PAGER = "less -FirSwX";
    SSH_ASKPASS = "";
    NIX_SHELL_PRESERVE_PROMPT = "1";
    CLAUDE_CONFIG_DIR = "$HOME/.config/claude";
  };

  home.shellAliases = {
    nrs = "cd ~/nixos-dotfiles/ && ./add.sh && sudo nixos-rebuild switch --flake ~/nixos-dotfiles#${targetHost}; cd -";
    nadd = "cd ~/nixos-dotfiles/ && ./add.sh; cd -";
  };

  home.packages = with pkgs; [
    curl
    fastfetch
    feh
    htop
    btop
    neovim
    nodejs
    ripgrep
    tmux
    wl-clipboard

    (texliveSmall.withPackages (
      ps: with ps; [
        ieeetran
        cite
        amsmath
        amsfonts
        algorithms
        graphics
        xcolor
        latexmk
        courier
        helvetic
      ]
    ))
  ];

  programs.bash.enable = true;

  programs.fzf = {
    enable = true;
    enableFishIntegration = false;
  };

  programs.git = {
    enable = true;
    settings = {
      init.defaultBranch = "main";
      pull.rebase = false;
      gpg.format = "ssh";
      commit.gpgsign = true;
    };
  };

  programs.claude-code = {
    enable = true;
  };

  xdg.configFile = builtins.mapAttrs (name: subpath: {
    source = create_symlink "${dotfiles}/${subpath}";
    recursive = true;
  }) configs;
}

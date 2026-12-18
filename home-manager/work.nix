{ inputs, config, pkgs, nixgl, ... }: {

  nixpkgs.config.allowUnfree = true;
  home = {
    username = "rschrijver";
    homeDirectory = "/home/rschrijver";
    # https://nixos.wiki/wiki/FAQ/When_do_I_update_stateVersion
    stateVersion = "23.05";
  };
  targets.genericLinux.nixGL = {
    packages = nixgl.packages;
    defaultWrapper = "nvidia";
    installScripts = [ "nvidia" ];
  };

  imports = [
    ./apps/aws-cli.nix
    ./apps/direnv.nix
    ./apps/terminal.nix
    ./apps/github-cli.nix
    ./apps/tmux/tmux.nix
    ./apps/nvim/nvim.nix
    ./apps/datalakes.nix
    ./apps/compositor
    ./apps/programming-languages/java.nix
  ];

  # Enable XDG packages so we can use existing dotfiles.
  xdg.enable = true;

  # Enable home-manager and git
  programs.home-manager.enable = true;

  programs.git.enable = true;

  # Nicely reload system units when changing configs
  systemd.user.startServices = "sd-switch";

  # Install java versions and expose them as system variables for jdtls to use
  java.runtimes = {
    "17" = pkgs.corretto17;
    "21" = pkgs.corretto21;
    "25" = pkgs.corretto25;
  };

  wayland.windowManager.hyprland.package = config.lib.nixGL.wrap pkgs.hyprland;

  news.display = "silent";
}

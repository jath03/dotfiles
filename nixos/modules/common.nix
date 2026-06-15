{ config, lib, pkgs, ... }:

{
  # ------------------- Nix settings -------------------
  nix.settings = {
    experimental-features = [ "nix-command" "flakes" ];
    auto-optimise-store = true;
    trusted-users = [ "jack" ];
  };

  nix.optimize.automatic = true;

  # ------------------- Locale / Time -------------------
  time.timeZone = "America/Chicago";

  # ------------------- User -------------------
  users.users.jack = {
    isNormalUser = true;
    extraGroups = [ "wheel" ];
    shell = pkgs.zsh;
  };

  # ------------------- Security -------------------
  services.openssh.enable = true;

  # ------------------- System packages -------------------
  environment.systemPackages = with pkgs; [
    # CLI essentials
    helix
    git
    ripgrep
    fzf
    zoxide

    # System utilities
    nixd
    btop
    pciutils
    usbutils
    jq
    tree
  ];

  # ------------------- Programs -------------------
  programs.starship.enable = true;
  programs.starship.settings = {
    format = "[NixOS] $all";
  };

  programs.direnv.enable = true;
  programs.direnv.silent = true;
  programs.pay-respects.enable = true;
  programs.pay-respects.alias = "fuck";

  programs.zsh = {
    enable = true;
    shellAliases = {
      nd = "nix develop";
    };
    shellInit = "eval \"$(pay-respects zsh --alias fuck)\"";
    loginShellInit = "cd";
    ohMyZsh = {
      enable = true;
      plugins = [
        "git"
        "zoxide"
        "fzf"
        "direnv"
        "starship"
        "sudo"
      ];
    };
  };

  environment.variables.EDITOR = "hx";

  # ------------------- State version -------------------
  system.stateVersion = "26.05";
}

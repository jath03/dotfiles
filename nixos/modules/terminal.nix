{ config, lib, pkgs, ... }:

{
  # ------------------- Packages -------------------
  environment.systemPackages = with pkgs; [
    # CLI essentials
    helix
    git
    ripgrep
    fzf
    zoxide
    nixd
  ];

  # ------------------- Programs -------------------
  programs.starship.enable = true;
  programs.starship.settings = {
    format = "NixOS $all";
  };

  programs.direnv.enable = true;
  programs.direnv.silent = true;
  programs.pay-respects.enable = true;
  programs.pay-respects.alias = "fuck";

  programs.zsh = {
    enable = true;
    shellAliases = {
      nd = "nix develop";
      rbs = "sudo nixos-rebuild switch";
    };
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
}

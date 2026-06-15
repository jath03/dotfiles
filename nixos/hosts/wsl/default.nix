{ config, lib, pkgs, ... }:

let
  # Use nixpkgs for claude-code (it's in nixos-unstable)
  unstable = import <nixos-unstable> { config = { allowUnfree = true; }; };
in {
  imports = [
    # NixOS-WSL module — requires the channel to be added separately
    # sudo nix-channel --add https://nixos.org/channels/nixos-unstable nixos-unstable
    # sudo nix-channel --update
    <nixos-wsl/modules>
    ../../modules/common.nix
  ];

  # ------------------- WSL specifics -------------------
  wsl.enable = true;
  wsl.defaultUser = "jack";

  # ------------------- Hostname (WSL inherits from Windows) -------------------
  networking.hostName = "nixos-wsl";
  networking.networkmanager.enable = false;

  # WSL doesn't need these
  services.openssh.enable = lib.mkForce false;

  # ------------------- Packages only for WSL -------------------
  environment.systemPackages = with pkgs; [
    unstable.claude-code
  ];

  # WSL-specific aliases (override the common ones)
  programs.zsh.shellAliases = {
    nd = "nix develop";
    rbe = "sudo hx /home/jack/projects/dotfiles/nixos/configuration.nix";
    rbs = "sudo nixos-rebuild switch";
    "update-channel" = "sudo nix-channel --update";
  };
}

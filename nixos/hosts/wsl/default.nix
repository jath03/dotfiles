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

  # ------------------- Packages only for WSL -------------------
  environment.systemPackages = with pkgs; [
    unstable.claude-code
  ];
}

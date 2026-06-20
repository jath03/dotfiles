{ config, lib, pkgs, ... }:

{
  imports = [
    ./terminal.nix
    ./user.nix
  ];
  # ------------------- Nix settings -------------------
  nix.settings = {
    experimental-features = [ "nix-command" "flakes" ];
  };

  nix.optimise.automatic = true;

  # ------------------- State version -------------------
  system.stateVersion = "26.05";
}

{ config, lib, pkgs, ... }:

{
  imports = [
    ../../modules/common.nix
  ];

  # ------------------- Hostname -------------------
  networking.hostName = "jack-desktop";
  networking.networkmanager.enable = true;

  # ------------------- Boot (UEFI + systemd-boot) -------------------
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # ------------------- Kernel ---------------------
  boot.kernelPackages = pkgs.linuxPackages_latest;
}

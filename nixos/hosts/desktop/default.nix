{ config, lib, pkgs, ... }:

{
  imports = [
    ./hardware-configuration.nix
    ../../modules/common.nix
  ];

  # ------------------- Hostname -------------------
  networking.hostName = "jack-desktop";
  networking.networkmanager.enable = true;

  # ------------------- Boot (UEFI + systemd-boot) -------------------
  boot.loader.system-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  boot.kernelParams = [
    "quiet"
    "amdgpu.ppfeaturemask=0xffffffff"
    "amdgpu.hw_i2c=1"
    "amdgpu.deep_color=1"
    "amdgpu.ngg=1"
    "iommu=pt"
  ];

  # Microcode for AMD Zen 3
  hardware.cpu.amd.updateMicrocode = true;
  hardware.enableRedistributableFirmware = true;

  # ------------------- AMD GPU -------------------
  hardware.opengl = {
    enable = true;
  };

  services.xserver.videoDrivers = [ "amdgpu" ];

  # ------------------- Audio (PipeWire) -------------------
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    jack.enable = true;
  };

  # ------------------- Printing -------------------
  services.printing.enable = true;

  # ------------------- Fonts -------------------
  fonts.packages = with pkgs; [
    noto-fonts
    noto-fonts-cjk
    noto-fonts-emoji
    (nerdfonts.override { fonts = [ "JetBrainsMono" "FiraCode" "NerdFontsSymbolsOnly" ]; })
    liberation_ttf
    dejavu_fonts
  ];

  # ------------------- Desktop packages -------------------
  environment.systemPackages = with pkgs; [
    # GPU / Video
    libva
    libva-utils
    vdpauinfo
    clinfo

    # Network tooling
    networkmanagerapplet
    iw
    wirelesstools

    # Audio / Power
    alsa-utils
    powertop
  ];

  # Desktop-specific aliases
  programs.zsh.shellAliases = {
    nr = "sudo nixos-rebuild switch --flake /home/jack/bak/projects/dotfiles#desktop";
    nu = "nix flake update /home/jack/bak/projects/dotfiles";
  };
}

# Hardware config: jack-desktop
#   CPU: AMD Ryzen 9 5900X (12C/24T, Zen 3)
#   GPU: AMD Radeon RX 9070 (Navi 48, 1002:7550)
#   RAM: 32 GB + 8 GB swap
#   Boot: UEFI (nvme0n1p1 → /boot, nvme0n1p2 → /)
#   NVMe: Sabrent 476G (root), Intel 2T (/home)
#   SATA: Crucial 1T (/home/jack/Games)
#   Net: Intel I211 GigE, Intel Wi-Fi 5
#   Audio: AMD Starship HD Audio + Navi 48 HDMI Audio

{ config, lib, pkgs, modulesPath, ... }:

{
  imports = [ (modulesPath + "/installer/scan/not-detected.nix") ];

  boot.initrd.availableKernelModules = [ "nvme" "xhci_pci" "ahci" "usb_storage" "usbhid" "sd_mod" "sr_mod" ];
  boot.initrd.kernelModules = [ "amdgpu" ];
  boot.kernelModules = [ "kvm-amd" ];

  fileSystems."/" = {
    device = "/dev/disk/by-uuid/c9d66e8b-0866-41d9-8d89-90149954af44";
    fsType = "btrfs";
    options = [ "rw" "noatime" "compress=zstd:8" "ssd" "space_cache=v2" ];
  };

  fileSystems."/boot" = {
    device = "/dev/disk/by-uuid/16AE-7FFE";
    fsType = "vfat";
    options = [ "rw" "relatime" "fmask=0022" "dmask=0022" "codepage=437" "iocharset=ascii" "shortname=mixed" ];
  };

  fileSystems."/home" = {
    device = "/dev/disk/by-id/nvme-INTEL_SSDPEKNU020TZ_PHKA202102YC2P0C-part1";
    fsType = "btrfs";
    options = [ "rw" "relatime" "autodefrag" "compress-force=zstd" ];
  };

  fileSystems."/home/jack/Games" = {
    device = "/dev/disk/by-id/ata-CT1000BX500SSD1_2116E598F7DA-part1";
    fsType = "btrfs";
    options = [ "rw" "relatime" "autodefrag" "compress-force=zstd" ];
  };

  swapDevices = [{
    device = "/dev/disk/by-uuid/e9c64f5c-c9c0-4503-a5d2-d97f63626d12";
  }];

  boot.kernelParams = [
    "amdgpu.ppfeaturemask=0xffffffff"
    "amdgpu.hw_i2c=1"
    "amdgpu.deep_color=1"
    "amdgpu.ngg=1"
    "iommu=pt"
  ];

  # Microcode for AMD Zen 3
  hardware.cpu.amd.updateMicrocode = true;
  hardware.enableRedistributableFirmware = true;

  # Power management for Zen 3
  powerManagement.cpuFreqGovernor = lib.mkDefault "ondemand";
}

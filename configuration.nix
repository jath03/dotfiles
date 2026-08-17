# Edit this configuration file to define what should be installed on
# your system. Help is available in the configuration.nix(5) man page, on
# https://search.nixos.org/options and in the NixOS manual (`nixos-help`).

{ config, lib, pkgs, ... }:

{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
      ./disk-configuration.nix
    ];

  nix.settings = {
    experimental-features = [ "nix-command" "flakes" ];
  };

  # Use the systemd-boot EFI boot loader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # Use latest kernel.
  boot.kernelPackages = pkgs.linuxPackages_latest;

  networking.hostName = "jack-desktop"; # Define your hostname.

  # Configure network connections interactively with nmcli or nmtui.
  networking.networkmanager.enable = true;

  # Set your time zone.
  time.timeZone = "America/Chicago";

  # Configure network proxy if necessary
  # networking.proxy.default = "http://user:password@proxy:port/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

  # Select internationalisation properties.
  i18n.defaultLocale = "en_US.UTF-8";
  # console = {
  #   font = "Lat2-Terminus16";
  #   keyMap = "us";
  #   useXkbConfig = true; # use xkb.options in tty.
  # };

  # Enable the X11 windowing system.
  # services.xserver.enable = true;


  

  # Configure keymap in X11
  # services.xserver.xkb.layout = "us";
  # services.xserver.xkb.options = "eurosign:e,caps:escape";

  # Enable CUPS to print documents.
  # services.printing.enable = true;

  # Enable sound.
  services.pipewire = {
    enable = true;
    pulse.enable = true;
  };

  # services.spotifyd = {
  #   enable = true;
  #   settings = {
  #     global.bitrate = 320;
  #   };
  # };

  # Enable touchpad support (enabled default in most desktopManager).
  # services.libinput.enable = true;

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.jack = {
    isNormalUser = true;
    extraGroups = [ "wheel" "incus-admin" ]; # Enable ‘sudo’ for the user.
    shell = pkgs.zsh;
  };

  # List packages installed in system profile.
  # You can use https://search.nixos.org/ to find more packages (and options).
  environment.systemPackages = let orcaWayland = pkgs.symlinkJoin {
    name = "orca-slicer-fix";
    paths = [
      pkgs.orca-slicer
    ];
    buildInputs = [ pkgs.makeWrapper ];
    postBuild = ''
      wrapProgram $out/bin/orca-slicer \
        --prefix __GLX_VENDOR_LIBRARY_NAME : mesa \
        --prefix __EGL_VENDOR_LIBRARY_FILENAMES : ${pkgs.mesa}/share/glvnd/egl_vendor.d/50_mesa.json \
        --prefix MESA_LOADER_DRIVER_OVERRIDE : zink \
        --prefix GALLIUM_DRIVER : zink \
        --prefix LIBGL_KOPPER_DRI2 : 1 \
    '';
  }; in with pkgs; [
    helix # Do not forget to add an editor to edit configuration.nix! The Nano editor is also installed by default.
    git
    ripgrep
    fzf
    zoxide
    nixd
    codex
    pi-coding-agent
    kdePackages.yakuake
    kdePackages.kdeconnect-kde
    xhost
    btop-rocm
    usbutils  
    spotifyd
    prusa-slicer
    libreoffice-fresh
    # orcaWayland
    orca-slicer
    freecad
    proton-vpn
    qbittorrent
    mpv
    llama-cpp-vulkan
    amdgpu_top
  ];

  fonts.packages = with pkgs; [
    nerd-fonts.dejavu-sans-mono
  ];

  programs = {
    starship.enable = true;
    starship.settings = {
      format = "NixOS $all";
    };
    direnv.enable = true;
    direnv.silent = true;
    pay-respects.enable = true;
    pay-respects.alias = "fuck";
    zsh = {
      enable = true;
      shellAliases = {
        nd = "nix develop";
        rbs = "nixos-rebuild --flake /etc/nixos/ --sudo switch";
        rbb = "nixos-rebuild --flake /etc/nixos/ --sudo boot";
        rbe = "sudo hx /etc/nixos/configuration.nix";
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
    firefox.enable = true;
    xwayland.enable = true;
  };

  services = {
    desktopManager.plasma6.enable = true;
    displayManager.plasma-login-manager.enable = true;
  };


  environment.sessionVariables = {
    EDITOR = "hx";
    NIXOS_OZONE_WL = 1;
  };

  # Some programs need SUID wrappers, can be configured further or are
  # started in user sessions.
  # programs.mtr.enable = true;
  # programs.gnupg.agent = {
  #   enable = true;
  #   enableSSHSupport = true;
  # };

  # List services that you want to enable:

  # Enable the OpenSSH daemon.
  services.openssh.enable = true;
  services.flatpak.enable = true;

  virtualisation.incus.enable = true;
  networking.nftables.enable = true;

  networking.firewall.interfaces.incusbr0.allowedTCPPorts = [
    53
    67
  ];
  networking.firewall.interfaces.incusbr0.allowedUDPPorts = [
    53
    67
  ];

  # Open ports in the firewall.
  # networking.firewall.allowedTCPPorts = [ ... ];
  # networking.firewall.allowedUDPPorts = [ ... ];
  # Or disable the firewall altogether.
  # networking.firewall.enable = false;

  # Copy the NixOS configuration file and link it from the resulting system
  # (/run/current-system/configuration.nix). This is useful in case you
  # accidentally delete configuration.nix.
  # system.copySystemConfiguration = true;

  # This option defines the first version of NixOS you have installed on this particular machine,
  # and is used to maintain compatibility with application data (e.g. databases) created on older NixOS versions.
  #
  # Most users should NEVER change this value after the initial install, for any reason,
  # even if you've upgraded your system to a new NixOS release.
  #
  # This value does NOT affect the Nixpkgs version your packages and OS are pulled from,
  # so changing it will NOT upgrade your system - see https://nixos.org/manual/nixos/stable/#sec-upgrading for how
  # to actually do that.
  #
  # This value being lower than the current NixOS release does NOT mean your system is
  # out of date, out of support, or vulnerable.
  #
  # Do NOT change this value unless you have manually inspected all the changes it would make to your configuration,
  # and migrated your data accordingly.
  #
  # For more information, see `man configuration.nix` or https://nixos.org/manual/nixos/stable/options#opt-system.stateVersion .
  system.stateVersion = "26.05"; # Did you read the comment?

}


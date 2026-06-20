{ config, lib, pkgs, ... }:

{
  # ------------------- Locale / Time -------------------
  time.timeZone = "America/Chicago";

  # ------------------- User -------------------
  users.users.jack = {
    isNormalUser = true;
    extraGroups = [ "wheel" ];
    shell = pkgs.zsh;
    openssh.authorizedKeys.keys = [
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIORKCUDML+5xgRo0w5x9MHhgk8htYSv8GrzsS9ZqfxWA jackthughes@yahoo.com"
    ];
  };
}

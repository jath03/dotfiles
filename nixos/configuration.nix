# ╔══════════════════════════════════════════════════════════════╗
# ║  This file has been replaced by a modular flake structure.  ║
# ║  See: ./flake.nix  ./hosts/  ./modules/  ./homes/           ║
# ║                                                              ║
# ║  Build desktop:  nixos-rebuild switch --flake .#desktop      ║
# ║  Build WSL:      nixos-rebuild switch --flake .#wsl          ║
# ╚══════════════════════════════════════════════════════════════╝
{ ... }: { imports = []; }

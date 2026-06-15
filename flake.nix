{
  description = "Jack's NixOS configuration — desktop + WSL + ISO";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    nixos-generators = {
      url = "github:nix-community/nixos-generators";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, nixpkgs, nixos-generators, ... }:
    let
      system = "x86_64-linux";
      lib = nixpkgs.lib;
    in {
      # ---------- Desktop host ----------
      nixosConfigurations.desktop = lib.nixosSystem {
        inherit system;
        modules = [
          ./nixos/hosts/desktop/default.nix
        ];
      };

      # ---------- WSL host ----------
      nixosConfigurations.wsl = lib.nixosSystem {
        inherit system;
        modules = [
          ./nixos/hosts/wsl/default.nix
        ];
      };

      # ---------- ISO installer (test the desktop config in a live env) ----------
      iso = nixos-generators.nixosGenerate {
        inherit system;
        format = "iso";
        modules = [
          ./nixos/hosts/desktop/default.nix

          # ISO-specific tweaks
          ({ config, lib, pkgs, ... }: {
            # Allow the live user to become root without password
            users.users.nixos = {
              isNormalUser = true;
              extraGroups = [ "wheel" ];
              initialHashedPassword = "";
            };

            # Include install tools in the live environment
            environment.systemPackages = with pkgs; [
              nixos-install-tools
            ];
          })
        ];
      };
    };
}

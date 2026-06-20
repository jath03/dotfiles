{
  description = "Jack's NixOS configuration — desktop + WSL + ISO";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs = { self, nixpkgs, ... }:
    let
      system = "x86_64-linux";
      lib = nixpkgs.lib;
    in {
      # ---------- Desktop host ----------
      nixosConfigurations.desktop = lib.nixosSystem {
        inherit system;
        modules = [
          ./nixos/hosts/desktop/default.nix
          ./nixos/hosts/desktop/hardware-configuration.nix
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
      nixosConfigurations.iso = lib.nixosSystem {
        inherit system;
        modules = [
          ./nixos/hosts/desktop/default.nix

          # ISO-specific tweaks
          ({ config, lib, pkgs, ... }: {
            users.users.jack.initialHashedPassword = "$y$j9T$bJL.cs7n1q07FQz3/v1g..$3WNURQCDN0kIgczOAlGTFM7NU5H99nf5QyHuA/R.sR.";

            # Include install tools in the live environment
            environment.systemPackages = with pkgs; [
              nixos-install-tools
            ];
          })
        ];
      };

    };
}

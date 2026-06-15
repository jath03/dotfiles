#!/usr/bin/env bash
set -euo pipefail

# Install NixOS config as a flake-based setup
echo "→ Linking /etc/nixos to this repo..."
sudo rm -rf /etc/nixos
sudo ln -sf "$(pwd)/nixos" /etc/

if [[ "${1:-}" == "desktop" ]]; then
  echo "→ Rebuilding for desktop..."
  sudo nixos-rebuild switch --flake "$(pwd)/nixos#desktop" "${@:2}"
elif [[ "${1:-}" == "wsl" ]]; then
  echo "→ Adding nixos-unstable channel (required for WSL module)..."
  sudo nix-channel --add https://nixos.org/channels/nixos-unstable nixos-unstable 2>/dev/null || true
  sudo nix-channel --update
  echo "→ Rebuilding for WSL..."
  sudo nixos-rebuild switch --flake "$(pwd)/nixos#wsl" "${@:2}"
elif [[ -z "${1:-}" ]]; then
  echo "Usage: $0 {desktop|wsl} [extra-nixos-rebuild-args]"
  echo ""
  echo "Examples:"
  echo "  $0 desktop              # rebuild desktop config"
  echo "  $0 desktop --upgrade    # rebuild + upgrade flake inputs"
  echo "  $0 wsl                  # rebuild WSL config"
  exit 1
fi

echo "→ Syncing .config..."
rsync -av "$(pwd)/.config/" "$HOME/.config/"
echo "✓ Done"

#!/usr/bin/env bash

# Install NixOS config
sudo rm -r /etc/nixos
sudo chown root:root /home/jack/projects/dotfiles/nixos/configuration.nix
sudo ln -s /home/jack/projects/dotfiles/nixos /etc/

# Add unstable channel
sudo nix-channel --add https://nixos.org/channels/nixos-unstable nixos-unstable
sudo nix-channel --update

rsync -av /home/jack/projects/dotfiles/.config/ /home/jack/.config/

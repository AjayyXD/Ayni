#!/usr/bin/env bash
set -euo pipefail

sudo pacman -S --needed tailscale openssh jq playerctl wayvnc
sudo systemctl enable --now tailscaled sshd
sudo tailscale up   # prints a login link if needed

host=$(tailscale status --self --json | jq -r '.Self.DNSName' | sed 's/\.$//')

echo "On your phone, use:"
echo "  host=$host"
echo "  user=$USER"
echo "  port=22"
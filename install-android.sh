#!/data/data/com.termux/files/usr/bin/bash
set -euo pipefail
cd "$(dirname "$0")"

pkg install -y openssh tmux clang make

read -rp "PC hostname: " host
read -rp "PC username: " user

mkdir -p ~/.config/ayni
read -rp "PC SSH port [22]: " port
port=${port:-22}
printf 'host=%s\nuser=%s\nport=%s\n' "$host" "$user" "$port" > ~/.config/ayni/config

[ -f ~/.ssh/id_ed25519 ] || ssh-keygen -t ed25519 -f ~/.ssh/id_ed25519
ssh-copy-id -p "$port" "$user@$host"

make -C client
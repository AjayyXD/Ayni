#!/data/data/com.termux/files/usr/bin/bash
set -euo pipefail
cd "$(dirname "$0")"

pkg install -y openssh tmux clang make

read -rp "PC hostname: " host
read -rp "PC username: " user

mkdir -p ~/.config/ayni
printf 'host=%s\nuser=%s\nport=2222\n' "$host" "$user" > ~/.config/ayni/config

[ -f ~/.ssh/id_ed25519 ] || ssh-keygen -t ed25519 -f ~/.ssh/id_ed25519
ssh-copy-id "$user@$host"

make -C client
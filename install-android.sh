#!/data/data/com.termux/files/usr/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
CLIENT=client

pkg install -y openssh make clang
git submodule update --init "$CLIENT"

read -rp "PC hostname: " host
read -rp "PC username: " user
read -rp "PC SSH port [22]: " port

mkdir -p ~/.config
(umask 077; printf 'host=%s\nport=%s\nuser=%s\n' \
    "$host" "${port:-22}" "$user" > ~/.config/phone-remote.conf)

make -C "$CLIENT" install
phone-remote setup   # creates the key and copies it to the PC
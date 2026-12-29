#!/data/data/com.termux/files/usr/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
 
pkg install -y git openssh make clang
 
# find the client folder from .gitmodules
key=$(git config -f .gitmodules --name-only --get-regexp '\.url$' 'Ayni-client')
client=$(git config -f .gitmodules "${key%.url}.path")
git submodule update --init "$client"
 
make -C "$client" install
phone-remote reconfig   # host, port, username
phone-remote setup      # creates a key and copies it to the PC
 
echo "Done. Start with: phone-remote"
 
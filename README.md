# Ayni

Control your Linux PC from your Android phone over SSH and Tailscale.

## Features

- **Music control:** play/pause, next and previous for media on the PC, using `playerctl`.
- **Screen sharing:** mirror or extend the PC screen to your phone with `wayvnc` and AVNC.
- **Full shell:** a real terminal on the PC, straight from the phone menu.
- **Works across networks:** both devices only need to be on the same tailnet.

**Planned:** `sessionctl`, to suspend, lock and wake the PC.

**Known issue:** seek ignores the number given and always moves about 5 seconds.

## How it works

```
Android (client in Termux)  --SSH over Tailscale-->  Linux PC (modules)
AVNC on Android             <------ VNC -----------  wayvnc (screenctl)
```

## Repository layout

| Path | What it is | Runs on |
|---|---|---|
| `modules/music_control` | musicctl, the media controls | PC |
| `modules/screenctl` | screen mirroring and extending | PC |
| `client` | menu-based remote (music / screen / shell) | Android |

Each folder is a git submodule with its own README.

## Requirements

**PC:** Arch Linux, a Wayland compositor supported by `wayvnc` (such as Hyprland), `git` and `base-devel`.

**Android:** [Termux](https://termux.dev), Tailscale and AVNC.

## Installation

### 1. PC

```bash
git clone --recurse-submodules https://github.com/AjayyXD/Ayni.git
cd Ayni
./install-pc.sh
```

This installs the dependencies, enables `sshd` and Tailscale, builds the modules, and prints your **hostname** and **username**. Keep them for step 3.

If Tailscale prints a login link, open it and sign in.

### 2. Tailscale on Android

1. Install the Tailscale app.
2. Sign in with the **same account** as the PC.
3. Turn the VPN on.

### 3. Android client

In Termux:

```bash
pkg install -y git
git clone --recurse-submodules https://github.com/AjayyXD/Ayni.git
cd Ayni
bash install-android.sh
```

Enter the hostname and username from step 1. You will be asked for your PC password once, to copy the SSH key.

## Finding your PC's address

Run these on the PC:

```bash
tailscale status --self   # device name
tailscale ip -4           # Tailscale IP (100.x.y.z)
```

With MagicDNS enabled, use the device name. Otherwise use the IP. SSH uses port **22**, so no port search is needed.

## Usage

Open the client on your phone and pick from the menu:

- **Music:** play/pause, next, previous.
- **Screen:** choose mirror or extend, and AVNC opens to show it.
- **Shell:** a full terminal on the PC.

## Updating

```bash
git pull
git submodule update --init --recursive
./install-pc.sh            # on the PC
bash install-android.sh    # on Android
```

## Troubleshooting

| Problem | Fix |
|---|---|
| Module folders are empty | `git submodule update --init --recursive` |
| Hostname does not resolve | Use the output of `tailscale ip -4` |
| Connection times out | Check Tailscale is on for both devices and the PC is awake |
| Connection refused | `sudo systemctl enable --now sshd` |
| Asks for a password every time | Run `ssh-copy-id user@host` in Termux |
| Music controls do nothing | Start a player on the PC and check `playerctl status` |

## Security

Use SSH keys, and never commit passwords or Tailscale auth keys. Keep VNC reachable only over your tailnet.
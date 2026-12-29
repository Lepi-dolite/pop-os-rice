# Pop!_OS rice

Portable pieces of my Sway/Kitty/GTK/Capri desktop setup.

## What is included
- Sway config, cheatsheet, keybindings, and wallpaper
- Kitty config and the crimson `#FA0020` ANSI accent override
- GTK 3/4 CSS and the `gtk_theme` theme
- Capri/Synaps Avatar settings and desktop launcher (not the avatar binary, packs, session history, or credentials)

## Install on a new machine
```bash
git clone <your-repository-url> ~/pop-os-rice
cd ~/pop-os-rice
./install.sh
```

The installer replaces `__HOME__` with the new account's home directory and saves overwritten files in `~/.rice-backup-<timestamp>`.

## Required apps
Install the usual desktop pieces first: `sway`, `kitty`, `waybar`, `wofi`, `brightnessctl`, `pactl`, `nautilus`, and the fonts used by the config (Maple Mono and CaskaydiaCove Nerd Font). Install Synaps Avatar separately; this repository deliberately excludes its 100+ MB asset pack, binaries, chat history, and any credentials.

## Capri bindings
- `Super+C`: talk to Capri
- `Super+Ctrl+T`: open the Capri terminal chat
- `Super+Shift+T`: alternate Capri terminal chat shortcut

## Safety
This repository intentionally excludes SSH keys, logins, OAuth tokens, Synaps session history, Flatpak data, downloaded binaries, and Spicetify/Vencord installs.

## Random anime player

Put local video files under `~/90sanime`, then run:

```bash
90sanime
```

The command picks a random `.mkv`, `.mp4`, `.webm`, `.avi`, or `.mov` and launches it in `mpv`; when it ends, another random episode starts. Press `q` in mpv or `Ctrl+C` in the terminal to stop. Set `90SANIME_DIR=/path/to/folder` to use another folder.

The media folder is intentionally not included in GitHub.

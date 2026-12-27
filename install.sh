#!/usr/bin/env bash
# Installs the tracked desktop configuration into the current user's home directory.
set -euo pipefail
root=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
home=$HOME
backup="$home/.rice-backup-$(date +%Y%m%d-%H%M%S)"
mkdir -p "$backup"
install_file() {
  local relative=$1 source="$root/$1" target="$home/.$relative"
  [ -f "$source" ] || return 0
  mkdir -p "$(dirname "$target")"
  [ -e "$target" ] && cp -a "$target" "$backup/${relative//\//_}" || true
  sed "s|__HOME__|$home|g" "$source" > "$target"
}
install_file config/sway/config
install_file config/sway/cheatsheet.txt
install_file config/kitty/kitty.conf
install_file config/kitty/theme.conf
install_file config/gtk-3.0/gtk.css
install_file config/gtk-3.0/bookmarks
install_file config/gtk-4.0/gtk.css
install_file config/gtk-4.0/gtk.css.bak
install_file config/synaps-avatar/settings.toml
install_file local/share/applications/synaps-avatar.desktop
if [ -d "$root/config/gtk-4.0/cosmic" ]; then
  mkdir -p "$home/.config/gtk-4.0"
  cp -a "$root/config/gtk-4.0/cosmic" "$home/.config/gtk-4.0/"
fi
mkdir -p "$home/.themes" "$home/Pictures/wallpapers"
cp -a "$root/themes/gtk_theme" "$home/.themes/"
find "$root/wallpapers" -maxdepth 1 -type f -exec cp -a {} "$home/Pictures/wallpapers/" \;
printf 'Installed. Existing files, if any, were backed up to %s\n' "$backup"
printf 'Log out/in or run: swaymsg reload\n'

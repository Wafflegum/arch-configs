#!/bin/bash
set -e

BACKUPDIR="$HOME/backup/arch-configs"
WALLPAPERDIR="$HOME/Pictures/wallpapers"
CONFIGS="hypr nvim wofi wlogout waybar kitty wal swaync swappy nwg-look fastfetch rofi"

mkdir -p "$BACKUPDIR"

# rm first: plain cp -r would nest hypr/hypr on reruns and keep deleted files
for c in $CONFIGS; do
	rm -rf "${BACKUPDIR:?}/$c"
	cp -r "$HOME/.config/$c" "$BACKUPDIR/$c"
done

if [ -d "$WALLPAPERDIR" ]; then
	rm -rf "$BACKUPDIR/wallpapers"
	cp -r "$WALLPAPERDIR" "$BACKUPDIR/wallpapers"
else
	echo "Wallpaper directory not found"
fi

cd "$BACKUPDIR"
git add -A
git diff --cached --quiet && { echo "No changes"; exit 0; }
git commit -qm "Backup $(date '+%Y-%m-%d %H:%M')"
git push -u origin main
echo "Backup committed"

#!/bin/bash
set -e

DOTFILES="$(cd "$(dirname "$0")" && pwd)"
BACKUP="$HOME/dotfiles-backup-$(date +%Y%m%d-%H%M%S)"

link() {
    local rel="$1"
    src="$DOTFILES/source/$rel"
    dst="$HOME/$rel"
    mkdir -p "$(dirname "$dst")"
    if [ -e "$dst" ] && [ ! -L "$dst" ]; then
        mkdir -p "$BACKUP"
        mv "$dst" "$BACKUP/"
        echo "  backed up $dst -> $BACKUP/"
    fi
    ln -sf "$src" "$dst"
    echo "  linked $src -> $dst"
}

echo "Installing blue-ocean-dotfiles..."

link ".config/hypr/hyprland.lua"
link ".config/hypr/colors.lua"
link ".config/waybar/config.jsonc"
link ".config/waybar/style.css"
link ".config/waybar/colors.css"
link ".config/rofi/config.rasi"
link ".local/bin/hyprctl-dispatch"

echo "Done. Backups (if any) in $BACKUP"

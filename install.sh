#!/bin/bash
set -e

DOTFILES="$(cd "$(dirname "$0")" && pwd)"
BACKUP="$HOME/dotfiles-backup-$(date +%Y%m%d-%H%M%S)"

PACKAGES_COMMON=(
    waybar
    rofi
    kitty
    brightnessctl
    pipewire-pulse
    networkmanager
    wlogout
    dunst
    hyprpaper
    hyprlock
    grim
    slurp
    wl-clipboard
    socat
    ttf-jetbrains-mono-nerd
)

detect_pm() {
    if command -v apt &>/dev/null; then
        PM="apt"
        PM_INSTALL="sudo apt install -y"
        PACKAGES=("${PACKAGES_COMMON[@]}")
        PACKAGES+=(
            grimblast
            fonts-jetbrains-mono
        )
    elif command -v pacman &>/dev/null; then
        PM="pacman"
        PM_INSTALL="sudo pacman -S --noconfirm"
        PACKAGES=("${PACKAGES_COMMON[@]}")
        PACKAGES+=(
            grimblast
        )
    elif command -v dnf &>/dev/null; then
        PM="dnf"
        PM_INSTALL="sudo dnf install -y"
        PACKAGES=("${PACKAGES_COMMON[@]}")
        PACKAGES+=(
            grimblast
            jetbrains-mono-fonts
        )
    elif command -v zypper &>/dev/null; then
        PM="zypper"
        PM_INSTALL="sudo zypper install -y"
        PACKAGES=("${PACKAGES_COMMON[@]}")
    elif command -v xbps-install &>/dev/null; then
        PM="xbps"
        PM_INSTALL="sudo xbps-install -y"
        PACKAGES=("${PACKAGES_COMMON[@]}")
    else
        echo "Unknown package manager. Install packages manually."
        return 1
    fi
    return 0
}

install_packages() {
    echo "Detected package manager: $PM"
    echo "Installing packages..."

    local missing=()
    for pkg in "${PACKAGES[@]}"; do
        if ! command -v "$pkg" &>/dev/null && ! pacman -Qi "$pkg" &>/dev/null 2>&1 && \
           ! dpkg -s "$pkg" &>/dev/null 2>&1 && ! rpm -q "$pkg" &>/dev/null 2>&1; then
            missing+=("$pkg")
        fi
    done

    if [ ${#missing[@]} -eq 0 ]; then
        echo "  all packages already installed"
        return
    fi

    $PM_INSTALL "${missing[@]}"
}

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

detect_pm && install_packages

link ".config/hypr/hyprland.lua"
link ".config/hypr/colors.lua"
link ".config/waybar/config.jsonc"
link ".config/waybar/style.css"
link ".config/waybar/colors.css"
link ".config/rofi/config.rasi"
link ".local/bin/hyprctl-dispatch"

echo "Done. Backups (if any) in $BACKUP"

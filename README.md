# blue-ocean-dotfiles

Hyprland dotfiles with a blue-ocean theme.

## What's included

| Component | Config |
|-----------|--------|
| **Hyprland** | Lua-based config with keybinds, rules, and monitors |
| **Waybar** | HyDE-inspired bar with pill groups, appmenu, and system modules |
| **Rofi** | Launcher styled to match the blue-ocean palette |
| **Scripts** | `hyprctl-dispatch` — Lua-compatible dispatch wrapper for workspace switching |

## Requirements

- Hyprland ≥ 0.56 (Lua config)
- Waybar ≥ 0.15
- Rofi
- brightnessctl, pulseaudio, networkmanager, wlogout

## Install

```bash
git clone https://github.com/nexosdeveloper/blue-ocean-dotfiles.git ~/Projects/blue-ocean-dotfiles
cd ~/Projects/blue-ocean-dotfiles
chmod +x install.sh
./install.sh
```

The script creates symlinks from your home directory to files in `source/`.
Existing files are backed up to `~/dotfiles-backup-<timestamp>/`.

#!/usr/bin/env bash
set -e

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

link_file() {
    local src="$1"
    local dst="$2"
    mkdir -p "$(dirname "$dst")"
    ln -sfn "$src" "$dst"
    echo "Linked: $dst -> $src"
}

# 1. Symlink shell & user configs
link_file "$DOTFILES_DIR/bashrc" "$HOME/.bashrc"
link_file "$DOTFILES_DIR/config/theme/colors.env" "$HOME/.config/theme/colors.env"
link_file "$DOTFILES_DIR/config/kitty/kitty.conf" "$HOME/.config/kitty/kitty.conf"
link_file "$DOTFILES_DIR/config/sway/config" "$HOME/.config/sway/config"
link_file "$DOTFILES_DIR/config/waybar/config.jsonc" "$HOME/.config/waybar/config.jsonc"
link_file "$DOTFILES_DIR/config/waybar/style.css" "$HOME/.config/waybar/style.css"
link_file "$DOTFILES_DIR/config/nvim/init.lua" "$HOME/.config/nvim/init.lua"
link_file "$DOTFILES_DIR/config/qutebrowser/config.py" "$HOME/.config/qutebrowser/config.py"

# 2. Symlink user scripts
chmod +x "$DOTFILES_DIR"/local/bin/*
link_file "$DOTFILES_DIR/local/bin/apply-theme" "$HOME/.local/bin/apply-theme"
link_file "$DOTFILES_DIR/local/bin/wifi-popup" "$HOME/.local/bin/wifi-popup"
link_file "$DOTFILES_DIR/local/bin/wifi-status" "$HOME/.local/bin/wifi-status"
link_file "$DOTFILES_DIR/local/bin/ethernet-tui" "$HOME/.local/bin/ethernet-tui"
link_file "$DOTFILES_DIR/local/bin/temp-status" "$HOME/.local/bin/temp-status"
link_file "$DOTFILES_DIR/local/bin/gpu-status" "$HOME/.local/bin/gpu-status"
link_file "$DOTFILES_DIR/local/bin/cpu-status" "$HOME/.local/bin/cpu-status"
link_file "$DOTFILES_DIR/local/bin/mem-status" "$HOME/.local/bin/mem-status"
link_file "$DOTFILES_DIR/local/bin/cube-lock" "$HOME/.local/bin/cube-lock"
link_file "$DOTFILES_DIR/local/bin/clip-pick" "$HOME/.local/bin/clip-pick"
link_file "$DOTFILES_DIR/local/bin/power-menu" "$HOME/.local/bin/power-menu"
link_file "$DOTFILES_DIR/local/bin/audio-popup" "$HOME/.local/bin/audio-popup"

# 2.5 Sylink media resources
#link_file "$DOTFILES_DIR/res/desktop.jpg" "$HOME/Pictures/Wallpapers/desktop.jpg"

# 3. Optional ThinkPad/Intel Wi-Fi tweak
#read -rp "Install /etc/modprobe.d/iwlwifi.conf (Intel AX201 power-save fix)? [y/N]: " ans
#if [[ "$ans" =~ ^[Yy]$ ]]; then
#    sudo cp "$DOTFILES_DIR/system/iwlwifi.conf" /etc/modprobe.d/iwlwifi.conf
#    echo "Installed /etc/modprobe.d/iwlwifi.conf"
#fi

# 4. Generate theme files & reload
"$HOME/.local/bin/apply-theme"

echo "Dotfiles installation complete!"


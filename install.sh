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

# 2. Symlink user scripts & theme hooks
chmod +x "$DOTFILES_DIR"/local/bin/* "$DOTFILES_DIR"/local/share/theme-hooks/*.sh
for script in "$DOTFILES_DIR"/local/bin/*; do
    [ -f "$script" ] || continue
    link_file "$script" "$HOME/.local/bin/$(basename "$script")"
done
link_file "$DOTFILES_DIR/local/share/theme-hooks" "$HOME/.local/share/theme-hooks"

# 2.5 Symlink media resources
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

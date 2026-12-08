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

# 2.2 Symlink systemd user services, desktop entries & configure Transmission
read -rp "Configure Transmission daemon, magnet handlers & settings? [y/N]: " ans_torrent
if [[ "$ans_torrent" =~ ^[Yy]$ ]]; then
    for unit in "$DOTFILES_DIR"/config/systemd/user/*; do
        [ -f "$unit" ] || continue
        link_file "$unit" "$HOME/.config/systemd/user/$(basename "$unit")"
    done
    
    for app in "$DOTFILES_DIR"/local/share/applications/*.desktop; do
        [ -f "$app" ] || continue
        link_file "$app" "$HOME/.local/share/applications/$(basename "$app")"
    done
    
    xdg-mime default torrent-handler.desktop x-scheme-handler/magnet application/x-bittorrent 2>/dev/null || true
    gio mime x-scheme-handler/magnet torrent-handler.desktop 2>/dev/null || true
    gio mime application/x-bittorrent torrent-handler.desktop 2>/dev/null || true
    update-desktop-database "$HOME/.local/share/applications" 2>/dev/null || true
    
    if command -v transmission-daemon >/dev/null 2>&1; then
        mkdir -p "$HOME/Downloads/Torrents/.tmp"
        systemctl --user daemon-reload
        systemctl --user enable --now transmission-daemon
        systemctl --user stop transmission-daemon
    
        python3 - << 'EOF'
import json, os

path = os.path.expanduser("~/.config/transmission-daemon/settings.json")
with open(path, "r") as f:
    cfg = json.load(f)

cfg["download-dir"] = os.path.join(os.environ["HOME"], "Downloads", "Torrents")
cfg["incomplete-dir"] = os.path.join(os.environ["HOME"], "Downloads", "Torrents", ".tmp")
cfg["incomplete-dir-enabled"] = True
cfg["ratio-limit"] = 2.0
cfg["ratio-limit-enabled"] = True
cfg["script-torrent-done-enabled"] = True
cfg["script-torrent-done-filename"] = os.path.join(os.environ["HOME"], ".local", "bin", "torrent-done")
cfg["script-torrent-done-seeding-enabled"] = True
cfg["script-torrent-done-seeding-filename"] = os.path.join(os.environ["HOME"], ".local", "bin", "torrent-seeded")

with open(path, "w") as f:
    json.dump(cfg, f, indent=4)
EOF

        systemctl --user start transmission-daemon
    fi
fi

# 2.3 Configure triggerhappy global screenshot hotkey (if triggerhappy is installed)
if command -v thd >/dev/null 2>&1; then
    if [[ "$(readlink -f /usr/local/bin/thd-screenshot 2>/dev/null)" != "$DOTFILES_DIR/system/thd-screenshot" ]] || \
       [[ "$(readlink -f /etc/triggerhappy/triggers.d/screenshot.conf 2>/dev/null)" != "$DOTFILES_DIR/system/screenshot.conf" ]]; then
        sudo mkdir -p /usr/local/bin /etc/triggerhappy/triggers.d
        sudo ln -sfn "$DOTFILES_DIR/system/thd-screenshot" /usr/local/bin/thd-screenshot
        sudo ln -sfn "$DOTFILES_DIR/system/screenshot.conf" /etc/triggerhappy/triggers.d/screenshot.conf
        echo "Linked triggerhappy screenshot configs"
    fi
    if ! systemctl is-enabled --quiet triggerhappy.service; then
        sudo systemctl enable --now triggerhappy.service
    fi
fi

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

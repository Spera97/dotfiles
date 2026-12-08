#!/usr/bin/env bash
set -e

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

link_path() {
    local src="$1"
    local dst="$2"
    mkdir -p "$(dirname "$dst")"
    if [ -d "$dst" ] && [ ! -L "$dst" ]; then
        rm -rf "$dst"
    fi
    ln -sfn "$src" "$dst"
    echo "Linked: $dst -> $src"
}

read_pkg_list() {
    local file="$1"
    [ -f "$file" ] || return 0
    grep -Ev '^\s*(#|$)' "$file"
}

install_official_pkgs() {
    local pkgs=("$@")
    [ ${#pkgs[@]} -eq 0 ] && return 0
    local missing
    missing=$(pacman -T "${pkgs[@]}" 2>/dev/null || true)
    if [ -n "$missing" ]; then
        echo "Installing missing official packages: $missing"
        # shellcheck disable=SC2086
        sudo pacman -S --needed --noconfirm $missing
    fi
}

install_aur_pkgs() {
    local pkgs=("$@")
    [ ${#pkgs[@]} -eq 0 ] && return 0
    local missing
    missing=$(pacman -T "${pkgs[@]}" 2>/dev/null || true)
    if [ -n "$missing" ]; then
        local helper=""
        if command -v yay >/dev/null 2>&1; then
            helper="yay"
        elif command -v paru >/dev/null 2>&1; then
            helper="paru"
        else
            echo "Warning: No AUR helper (yay/paru) found. Skipping AUR packages: $missing"
            return 0
        fi
        echo "Installing missing AUR packages via $helper: $missing"
        # shellcheck disable=SC2086
        "$helper" -S --needed --noconfirm $missing
    fi
}

# 0. Ask machine role & optional features up front
read -rp "Install graphical desktop environment (SwayFX/Waybar/GUI)? [Y/n]: " ans_gui
ans_gui="${ans_gui:-Y}"

ans_torrent="N"
if [[ "$ans_gui" =~ ^[Yy]$ ]]; then
    read -rp "Configure Transmission daemon, magnet handlers & settings? [y/N]: " ans_torrent
fi

ans_plymouth="N"
if command -v plymouth-set-default-theme >/dev/null 2>&1 || [ -d /usr/share/plymouth/themes ]; then
    read -rp "Install Penrose Plymouth boot splash theme? [y/N]: " ans_plymouth
fi

# 1. Install base packages & hardware-detected packages
mapfile -t base_pkgs < <(read_pkg_list "$DOTFILES_DIR/packages/base.txt")
install_official_pkgs "${base_pkgs[@]}"

# Auto-detect x86_64 CPU microcode
if [ "$(uname -m)" = "x86_64" ]; then
    if grep -q "GenuineIntel" /proc/cpuinfo 2>/dev/null; then
        install_official_pkgs intel-ucode
    elif grep -q "AuthenticAMD" /proc/cpuinfo 2>/dev/null; then
        install_official_pkgs amd-ucode
    fi
fi

# Auto-detect Wi-Fi hardware
if compgen -G "/sys/class/net/wl*" >/dev/null || compgen -G "/sys/class/ieee80211/*" >/dev/null; then
    mapfile -t wifi_pkgs < <(read_pkg_list "$DOTFILES_DIR/packages/wifi.txt")
    install_official_pkgs "${wifi_pkgs[@]}"
fi

# Auto-detect integrated backlight (laptop/tablet)
if compgen -G "/sys/class/backlight/*" >/dev/null; then
    mapfile -t laptop_pkgs < <(read_pkg_list "$DOTFILES_DIR/packages/laptop.txt")
    install_official_pkgs "${laptop_pkgs[@]}"
fi

# 2. Symlink core CLI configs (always needed, even on headless servers)
link_path "$DOTFILES_DIR/bashrc" "$HOME/.bashrc"
for file in "$DOTFILES_DIR"/config/nvim/*; do
    [ -f "$file" ] || continue
    link_path "$file" "$HOME/.config/nvim/$(basename "$file")"
done

# 3. GUI Desktop setup (skipped on headless machines)
if [[ "$ans_gui" =~ ^[Yy]$ ]]; then
    mapfile -t gui_pkgs < <(read_pkg_list "$DOTFILES_DIR/packages/gui.txt")
    install_official_pkgs "${gui_pkgs[@]}"

    mapfile -t gui_aur_pkgs < <(read_pkg_list "$DOTFILES_DIR/packages/gui-aur.txt")
    install_aur_pkgs "${gui_aur_pkgs[@]}"

    # Auto-detect NVIDIA GPU (PCI vendor 0x10de) for GUI sessions
    if grep -qi "0x10de" /sys/bus/pci/devices/*/vendor 2>/dev/null; then
        install_official_pkgs nvidia-open-dkms nvidia-utils lib32-nvidia-utils
    fi

    # Automatically symlink all individual GUI config files under config/*
    while IFS= read -r -d '' file; do
        rel="${file#"$DOTFILES_DIR/config/"}"
        case "$rel" in
            nvim/*|systemd/*|transmission-daemon/*) continue ;;
        esac
        link_path "$file" "$HOME/.config/$rel"
    done < <(find "$DOTFILES_DIR/config" -type f -print0)

    # Symlink user scripts & theme hooks
    chmod +x "$DOTFILES_DIR"/local/bin/* "$DOTFILES_DIR"/local/share/theme-hooks/*.sh
    for script in "$DOTFILES_DIR"/local/bin/*; do
        [ -f "$script" ] || continue
        link_path "$script" "$HOME/.local/bin/$(basename "$script")"
    done
    link_path "$DOTFILES_DIR/local/share/theme-hooks" "$HOME/.local/share/theme-hooks"

    # Symlink cube-lock animation frames
    if [ -d "$DOTFILES_DIR/res/cube-lock" ]; then
        link_path "$DOTFILES_DIR/res/cube-lock" "$HOME/.local/share/cube-lock"
    fi

    # Configure triggerhappy global screenshot hotkey
    if command -v thd >/dev/null 2>&1; then
        if [[ "$(readlink -f /usr/local/bin/thd-screenshot 2>/dev/null)" != "$DOTFILES_DIR/system/thd-screenshot" ]] || \
           [[ "$(readlink -f /etc/triggerhappy/triggers.d/screenshot.conf 2>/dev/null)" != "$DOTFILES_DIR/system/screenshot.conf" ]]; then
            sudo mkdir -p /usr/local/bin /etc/triggerhappy/triggers.d
            sudo ln -sfn "$DOTFILES_DIR/system/thd-screenshot" /usr/local/bin/thd-screenshot
            sudo ln -sfn "$DOTFILES_DIR/system/screenshot.conf" /etc/triggerhappy/triggers.d/screenshot.conf
            echo "Linked triggerhappy screenshot configs"
            sudo systemctl restart triggerhappy.service 2>/dev/null || true
        fi
        if ! systemctl is-enabled --quiet triggerhappy.service; then
            sudo systemctl enable --now triggerhappy.service
        fi
    fi

    # Optional: Transmission daemon, magnet handlers & settings
    if [[ "$ans_torrent" =~ ^[Yy]$ ]]; then
        mapfile -t torrent_pkgs < <(read_pkg_list "$DOTFILES_DIR/packages/torrent.txt")
        mapfile -t torrent_aur_pkgs < <(read_pkg_list "$DOTFILES_DIR/packages/torrent-aur.txt")
        install_official_pkgs "${torrent_pkgs[@]}"
        install_aur_pkgs "${torrent_aur_pkgs[@]}"

        for unit in "$DOTFILES_DIR"/config/systemd/user/*; do
            [ -f "$unit" ] || continue
            link_path "$unit" "$HOME/.config/systemd/user/$(basename "$unit")"
        done

        for app in "$DOTFILES_DIR"/local/share/applications/*.desktop; do
            [ -f "$app" ] || continue
            link_path "$app" "$HOME/.local/share/applications/$(basename "$app")"
        done

        xdg-mime default torrent-handler.desktop x-scheme-handler/magnet application/x-bittorrent 2>/dev/null || true
        gio mime x-scheme-handler/magnet torrent-handler.desktop 2>/dev/null || true
        gio mime application/x-bittorrent torrent-handler.desktop 2>/dev/null || true
        update-desktop-database "$HOME/.local/share/applications" 2>/dev/null || true

        if command -v transmission-daemon >/dev/null 2>&1; then
            mkdir -p "$HOME/Downloads/Torrents/.tmp" "$HOME/.config/transmission-daemon"
            systemctl --user daemon-reload
            systemctl --user stop transmission-daemon 2>/dev/null || true
            sed "s|__HOME__|$HOME|g" "$DOTFILES_DIR/config/transmission-daemon/settings.json" > "$HOME/.config/transmission-daemon/settings.json"
            systemctl --user enable --now transmission-daemon
        fi
    fi

    # Generate theme files & reload live GUI session
    "$HOME/.local/bin/apply-theme"
fi

# 4. Optional: Plymouth Penrose boot splash
if [[ "$ans_plymouth" =~ ^[Yy]$ ]] && [ -d "$DOTFILES_DIR/res/plymouth/penrose" ]; then
    sudo mkdir -p /usr/share/plymouth/themes
    sudo rm -rf /usr/share/plymouth/themes/penrose
    sudo cp -r "$DOTFILES_DIR/res/plymouth/penrose" /usr/share/plymouth/themes/penrose
    if command -v plymouth-set-default-theme >/dev/null 2>&1; then
        sudo plymouth-set-default-theme -R penrose
    fi
    echo "Installed Penrose Plymouth theme"
fi

echo "Dotfiles installation complete!"


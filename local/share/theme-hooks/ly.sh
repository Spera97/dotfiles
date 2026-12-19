#!/usr/bin/env bash
set -e
[ -z "$BG" ] && source "$HOME/.config/theme/colors.env"

if [ -f /etc/ly/config.ini ]; then
    sudo sed -i \
        -e "s/^#\?[[:space:]]*animation = .*/animation = gameoflife/" \
        -e "s/^#\?[[:space:]]*bg = .*/bg = 0x00${BG}/" \
        -e "s/^#\?[[:space:]]*fg = .*/fg = 0x00${FG}/" \
        -e "s/^#\?[[:space:]]*border_fg = .*/border_fg = 0x00${ACCENT}/" \
        -e "s/^#\?[[:space:]]*error_bg = .*/error_bg = 0x00${BG}/" \
        -e "s/^#\?[[:space:]]*error_fg = .*/error_fg = 0x01${RED}/" \
        -e "s/^#\?[[:space:]]*gameoflife_fg = .*/gameoflife_fg = 0x00${GREEN}/" \
        /etc/ly/config.ini
fi

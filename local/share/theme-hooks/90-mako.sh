#!/usr/bin/env bash
set -e
[ -z "$BG" ] && source "$HOME/.config/theme/colors.env"

mkdir -p "$HOME/.config/mako"
cat << INNER > "$HOME/.config/mako/config"
font=${FONT} ${FONT_SIZE}
background-color=#${BG}dd
text-color=#${FG_BRIGHT}
border-color=#${ACCENT}
border-size=${BORDER_WIDTH}
border-radius=${RADIUS}
padding=12
margin=12
width=340
default-timeout=4000
icons=1
icon-path=/usr/share/icons/Papirus-Dark

[urgency=high]
border-color=#${RED}
default-timeout=0
INNER

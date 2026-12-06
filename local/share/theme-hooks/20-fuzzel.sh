#!/usr/bin/env bash
set -e
[ -z "$BG" ] && source "$HOME/.config/theme/colors.env"

mkdir -p "$HOME/.config/fuzzel"
cat << INNER > "$HOME/.config/fuzzel/fuzzel.ini"
[main]
font=${FONT}:size=${FONT_SIZE}
prompt="❯ "
icon-theme=Papirus-Dark
width=45
lines=12
horizontal-pad=16
vertical-pad=12
inner-pad=8

[colors]
background=${BG}f2
text=${FG}ff
prompt=${BRIGHT_BLUE}ff
placeholder=${BRIGHT_BLACK}ff
input=${FG_BRIGHT}ff
match=${ACCENT}ff
selection=${ACCENT}ff
selection-text=${BG}ff
selection-match=${BG}ff
counter=${CYAN}ff
border=${ACCENT}ff

[border]
width=${BORDER_WIDTH}
radius=${RADIUS}
INNER

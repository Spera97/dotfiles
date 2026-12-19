#!/usr/bin/env bash
set -e
[ -z "$BG" ] && source "$HOME/.config/theme/colors.env"

mkdir -p "$HOME/.config/nvim"
cat << INNER > "$HOME/.config/nvim/colors.lua"
return {
    bg             = "#${BG}",
    fg             = "#${FG}",
    fg_bright      = "#${FG_BRIGHT}",
    accent         = "#${ACCENT}",
    bright_black   = "#${BRIGHT_BLACK}",
    bright_red     = "#${BRIGHT_RED}",
    bright_green   = "#${BRIGHT_GREEN}",
    bright_yellow  = "#${BRIGHT_YELLOW}",
    bright_magenta = "#${BRIGHT_MAGENTA}",
}
INNER

#!/usr/bin/env bash
set -e
[ -z "$BG" ] && source "$HOME/.config/theme/colors.env"

mkdir -p "$HOME/.config/sway"
cat << INNER > "$HOME/.config/sway/theme.conf"
font pango:${FONT} 10
default_border pixel ${BORDER_WIDTH}
corner_radius ${RADIUS}
gaps inner ${GAPS}

# class                 border         backgr.   text          indicator      child_border
client.focused          #${ACCENT}     #${BG}    #${FG_BRIGHT} #${BRIGHT_BLUE} #${ACCENT}
client.focused_inactive #${BRIGHT_BLACK} #${BG}    #${FG}        #${BRIGHT_BLACK} #${BRIGHT_BLACK}
client.unfocused        #1c2222        #${BG}    #${BRIGHT_BLACK} #1c2222       #1c2222
client.urgent           #${RED}        #${RED}   #${BG}        #${BRIGHT_RED}   #${RED}
INNER

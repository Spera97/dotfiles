#!/usr/bin/env bash
set -e
[ -z "$BG" ] && source "$HOME/.config/theme/colors.env"

mkdir -p "$HOME/.config/waybar"
cat << INNER > "$HOME/.config/waybar/colors.css"
@define-color bg #${BG};
@define-color fg #${FG};
@define-color fg_bright #${FG_BRIGHT};
@define-color accent #${ACCENT};
@define-color black #${BLACK};
@define-color bright_black #${BRIGHT_BLACK};
@define-color red #${RED};
@define-color bright_red #${BRIGHT_RED};
@define-color green #${GREEN};
@define-color bright_green #${BRIGHT_GREEN};
@define-color yellow #${YELLOW};
@define-color bright_yellow #${BRIGHT_YELLOW};
@define-color blue #${BLUE};
@define-color bright_blue #${BRIGHT_BLUE};
@define-color magenta #${MAGENTA};
@define-color bright_magenta #${BRIGHT_MAGENTA};
@define-color cyan #${CYAN};
@define-color bright_cyan #${BRIGHT_CYAN};
INNER

cat << INNER > "$HOME/.config/waybar/theme.css"
* {
    font-family: "${FONT}", "JetBrainsMono Nerd Font", sans-serif;
    font-size: ${FONT_SIZE}px;
}

button,
#clock,
#battery,
#cpu,
#custom-cpu,
#memory,
#custom-memory,
#disk,
#temperature,
#backlight,
#custom-network,
#custom-torrent,
#custom-gpu,
#custom-temp,
#pulseaudio,
#custom-media,
#tray,
#mode,
#idle_inhibitor,
#scratchpad,
#language,
#power-profiles-daemon,
#custom-power {
    border-radius: ${RADIUS}px;
}
INNER

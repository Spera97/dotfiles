#!/usr/bin/env bash
set -e
[ -z "$BG" ] && source "$HOME/.config/theme/colors.env"

mkdir -p "$HOME/.config/kitty"
cat << INNER > "$HOME/.config/kitty/current-theme.conf"
font_family             $FONT
font_size               $FONT_SIZE.0
background              #$BG
foreground              #$FG
cursor                  #$CURSOR
selection_background    #$ACCENT
selection_foreground    #$BG

color0                  #$BLACK
color8                  #$BRIGHT_BLACK
color1                  #$RED
color9                  #$BRIGHT_RED
color2                  #$GREEN
color10                 #$BRIGHT_GREEN
color3                  #$YELLOW
color11                 #$BRIGHT_YELLOW
color4                  #$BLUE
color12                 #$BRIGHT_BLUE
color5                  #$MAGENTA
color13                 #$BRIGHT_MAGENTA
color6                  #$CYAN
color14                 #$BRIGHT_CYAN
color7                  #$WHITE
color15                 #$BRIGHT_WHITE

active_tab_foreground   #$BG
active_tab_background   #$ACCENT
inactive_tab_foreground #$FG
inactive_tab_background #$BG
INNER

#!/usr/bin/env bash
set -e
[ -z "$BG" ] && source "$HOME/.config/theme/colors.env"

mkdir -p "$HOME/.config/waybar"
cat << INNER > "$HOME/.config/waybar/style.css"
* {
    font-family: "${FONT}", "JetBrainsMono Nerd Font", sans-serif;
    font-size: ${FONT_SIZE}px;
}

window#waybar {
    background-color: alpha(#${BG}, 0.9);
    border-bottom: 2px solid #${BRIGHT_BLACK};
    color: #${FG};
}

window#waybar.hidden {
    opacity: 0.2;
}

button {
    box-shadow: inset 0 -3px transparent;
    border: none;
}

button:hover {
    background: inherit;
    box-shadow: inset 0 -3px #${FG_BRIGHT};
}

#pulseaudio:hover {
    background-color: #${YELLOW};
}

#workspaces button {
    padding: 0 5px;
    background-color: transparent;
    color: #${FG};
}

#workspaces button:hover {
    background: alpha(#${ACCENT}, 0.15);
}

#workspaces button.focused,
#workspaces button.active {
    background-color: #${ACCENT};
    color: #${BG};
    box-shadow: inset 0 -3px #${BRIGHT_BLUE};
}

#workspaces button.urgent {
    background-color: #${RED};
    color: #${BG};
}

#mode {
    background-color: #${YELLOW};
    color: #${BG};
    box-shadow: inset 0 -3px #${BRIGHT_YELLOW};
}

#scratchpad,
#custom-cpu,
#memory,
#custom-memory,
#custom-gpu,
#temperature,
#pulseaudio,
#custom-network,
#custom-torrent,
#custom-media,
#custom-audio,
#tray,
#mode,
#clock,
#custom-power {
    padding: 0 10px;
    color: #${FG_BRIGHT};
    border-radius: ${RADIUS}px;
}

#window,
#workspaces {
    margin: 0 4px;
}

.modules-left > widget:first-child > #workspaces {
    margin-left: 0;
}

.modules-right > widget:last-child > #workspaces {
    margin-right: 0;
}

#clock {
    background-color: #${BRIGHT_BLACK};
}

#battery {
    background-color: #${FG_BRIGHT};
    color: #${BG};
}

#battery.charging,
#battery.plugged {
    background-color: #${GREEN};
    color: #${BG};
}

@keyframes blink {
    to {
        background-color: #${FG_BRIGHT};
        color: #${BG};
    }
}

#battery.critical:not(.charging) {
    background-color: #${RED};
    animation: blink 0.5s steps(12) infinite alternate;
}

#power-profiles-daemon {
    padding-right: 15px;
}

#power-profiles-daemon.performance {
    background-color: #${RED};
}

#power-profiles-daemon.balanced {
    background-color: #${BLUE};
}

#power-profiles-daemon.power-saver {
    background-color: #${GREEN};
    color: #${BG};
}

#custom-cpu {
    background-color: #${GREEN};
    color: #${BG};
}

#custom-memory {
    background-color: #${MAGENTA};
    color: #${BG};
}

#custom-gpu {
    background-color: #${CYAN};
    color: #${BG};
}

#custom-temp {
    background-color: #${YELLOW};
    color: #${BG};
}

#custom-temp.warning {
    background-color: #${BRIGHT_YELLOW};
    color: #${BG};
}

#custom-temp.critical {
    background-color: #${RED};
    color: #${BG};
}

#backlight {
    background-color: #${CYAN};
    color: #${BG};
}

#custom-network {
    background-color: #${BLUE};
}

#custom-torrent {
    background-color: #${ACCENT};
    color: #${BG};
}

#custom-torrent.idle {
    background-color: #${BRIGHT_BLACK};
    color: #${FG};
}

#custom-torrent.stopped {
    background-color: #${RED};
    color: #${BG};
}

#custom-network.disconnected {
    background-color: #${RED};
}

#pulseaudio {
    background-color: #${BRIGHT_YELLOW};
    color: #${BG};
}

#pulseaudio.muted {
    background-color: #${BRIGHT_BLACK};
    color: #${FG};
}

#custom-media {
    background-color: #${BRIGHT_GREEN};
    color: #${BG};
    min-width: 100px;
}

#custom-audio.playing,
#custom-audio.paused {
    background-color: #${BRIGHT_GREEN};
    color: #${BG};
}

#custom-audio.normal {
    background-color: #${BRIGHT_BLACK};
    color: #${FG};
}

#custom-audio.down {
    background-color: #${BLACK};
    color: #${BRIGHT_BLACK};
}

#temperature {
    background-color: #${YELLOW};
    color: #${BG};
}

#temperature.critical {
    background-color: #${RED};
}

#tray {
    background-color: #${BLUE};
}

#tray > .passive {
    -gtk-icon-effect: dim;
}

#tray > .needs-attention {
    -gtk-icon-effect: highlight;
    background-color: #${RED};
}

#idle_inhibitor {
    background-color: #${BRIGHT_BLACK};
    color: #${FG};
}

#idle_inhibitor.activated {
    background-color: #${FG_BRIGHT};
    color: #${BG};
}

#language {
    background-color: #${CYAN};
    color: #${BG};
    padding: 0 5px;
    margin: 0 5px;
    min-width: 16px;
}

#keyboard-state {
    background-color: #${BRIGHT_GREEN};
    color: #${BG};
    margin: 0 5px;
    min-width: 16px;
}

#keyboard-state > label {
    padding: 0 5px;
}

#keyboard-state > label.locked {
    background-color: alpha(#${BG}, 0.25);
}

#scratchpad {
    background-color: alpha(#${BG}, 0.25);
}

#scratchpad.empty {
    background-color: transparent;
}

#custom-power {
    background-color: #${BRIGHT_RED};
    color: #${BG};
}
INNER


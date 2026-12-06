#!/usr/bin/env bash
set -e
if [ -z "$BG_R" ]; then
    source "$HOME/.config/theme/colors.env"
    BG_R=$((16#${BG:0:2}))
    BG_G=$((16#${BG:2:2}))
    BG_B=$((16#${BG:4:2}))
fi

mkdir -p "$HOME/.config/qt6ct/qss"
cat << INNER > "$HOME/.config/qt6ct/qt6ct.conf"
[Appearance]
icon_theme=Papirus-Dark
standard_dialogs=default
style=Fusion
custom_palette=false

[Fonts]
fixed="${FONT},${FONT_SIZE},-1,5,400,0,0,0,0,0,0,0,0,0,0,1"
general="${FONT},${FONT_SIZE},-1,5,400,0,0,0,0,0,0,0,0,0,0,1"

[Interface]
activate_item_on_single_click=1
buttonbox_layout=0
cursor_flash_time=1000
dialog_buttons_have_icons=1
double_click_interval=400
gui_effects=@Invalid()
keyboard_scheme=2
menus_have_icons=true
show_shortcuts_in_context_menus=true
stylesheets=$HOME/.config/qt6ct/qss/theme.qss
toolbutton_style=4
underline_shortcut=1
wheel_scroll_lines=3
INNER

cat << INNER > "$HOME/.config/qt6ct/qss/theme.qss"
QWidget {
    background-color: #${BG};
    color: #${FG};
    font-family: "${FONT}";
    font-size: ${FONT_SIZE}px;
}

QMenu {
    background-color: rgba(${BG_R}, ${BG_G}, ${BG_B}, 0.92);
    color: #${FG_BRIGHT};
    border: 1px solid #${BRIGHT_BLACK};
    border-radius: ${RADIUS}px;
    padding: 4px;
}

QMenu::item {
    background-color: transparent;
    padding: 5px 24px 5px 10px;
    border-radius: ${RADIUS}px;
}

QMenu::item:selected {
    background-color: #${ACCENT};
    color: #${BG};
}

QMenu::item:disabled {
    color: #${BRIGHT_BLACK};
}

QMenu::separator {
    height: 1px;
    background: #${BRIGHT_BLACK};
    margin: 4px 8px;
}

QToolTip {
    background-color: #${BG};
    color: #${FG_BRIGHT};
    border: 1px solid #${ACCENT};
    border-radius: ${RADIUS}px;
    padding: 4px 6px;
}
INNER

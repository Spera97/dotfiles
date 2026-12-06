#!/usr/bin/env bash
set -e
if [ -z "$BG_RGBA" ]; then
    source "$HOME/.config/theme/colors.env"
    BG_R=$((16#${BG:0:2}))
    BG_G=$((16#${BG:2:2}))
    BG_B=$((16#${BG:4:2}))
    BG_RGBA="rgba(${BG_R}, ${BG_G}, ${BG_B}, 0.50)"
    SIDEBAR_RGBA="rgba(${BG_R}, ${BG_G}, ${BG_B}, 0.92)"
fi

mkdir -p "$HOME/.config/gtk-3.0" "$HOME/.config/gtk-4.0"

cat << INNER > "$HOME/.config/gtk-3.0/settings.ini"
[Settings]
gtk-application-prefer-dark-theme=1
gtk-icon-theme-name=Papirus-Dark
gtk-font-name=${FONT} ${FONT_SIZE}
gtk-cursor-theme-size=24
INNER

cat << INNER > "$HOME/.config/gtk-3.0/gtk.css"
* {
    background-image: none;
}

window,
window.background,
dialog,
messagedialog,
filechooser,
.thunar {
    background-color: ${BG_RGBA};
    color: #${CURSOR};
    font-family: "${FONT}", sans-serif;
    font-size: ${FONT_SIZE}px;
}

scrolledwindow,
viewport,
.thunar view,
.thunar .view,
.thunar iconview,
.thunar treeview,
.thunar paned,
.thunar box,
filechooser box,
filechooser paned {
    background-color: transparent;
    color: #${CURSOR};
}

.thunar .sidebar,
placessidebar,
placessidebar list,
headerbar,
toolbar,
menubar,
statusbar {
    background-color: ${SIDEBAR_RGBA};
    color: #${CURSOR};
    border-color: #${BRIGHT_BLACK};
}

row:selected,
view:selected,
.view:selected,
iconview:selected,
treeview.view:selected,
placessidebar row:selected {
    background-color: #${ACCENT};
    color: #${BG};
    border-radius: ${RADIUS}px;
}

entry,
button {
    background-color: rgba(${BG_R}, ${BG_G}, ${BG_B}, 0.95);
    color: #${CURSOR};
    border: 1px solid #${BRIGHT_BLACK};
    border-radius: ${RADIUS}px;
}

button:hover,
entry:focus {
    border-color: #${ACCENT};
}
INNER

cp "$HOME/.config/gtk-3.0/settings.ini" "$HOME/.config/gtk-4.0/settings.ini"
cp "$HOME/.config/gtk-3.0/gtk.css" "$HOME/.config/gtk-4.0/gtk.css"
cat << INNER >> "$HOME/.config/gtk-4.0/gtk.css"
notebook, notebook > stack, list, row { background-color: transparent; color: #${CURSOR}; }
notebook > header, popover, popover > contents { background-color: ${SIDEBAR_RGBA}; color: #${CURSOR}; border-color: #${BRIGHT_BLACK}; }
notebook > header tab:checked { background-color: #${ACCENT}; color: #${BG}; border-radius: ${RADIUS}px; }
scale trough { background-color: rgba(${BG_R}, ${BG_G}, ${BG_B}, 0.95); border: 1px solid #${BRIGHT_BLACK}; border-radius: ${RADIUS}px; }
scale highlight { background-color: #${ACCENT}; border-radius: ${RADIUS}px; }
INNER

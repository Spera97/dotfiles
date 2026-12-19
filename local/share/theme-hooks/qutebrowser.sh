#!/usr/bin/env bash
set -e
[ -z "$BG" ] && source "$HOME/.config/theme/colors.env"

mkdir -p "$HOME/.config/qutebrowser"
cat << INNER > "$HOME/.config/qutebrowser/theme.py"
# Fonts
c.fonts.default_family = "${FONT}"
c.fonts.default_size = "${FONT_SIZE}pt"

# Statusbar
c.colors.statusbar.normal.bg = "#${BG}"
c.colors.statusbar.normal.fg = "#${FG}"
c.colors.statusbar.insert.bg = "#${BRIGHT_GREEN}"
c.colors.statusbar.insert.fg = "#${BG}"
c.colors.statusbar.command.bg = "#${BG}"
c.colors.statusbar.command.fg = "#${FG_BRIGHT}"
c.colors.statusbar.caret.bg = "#${BRIGHT_MAGENTA}"
c.colors.statusbar.caret.fg = "#${BG}"
c.colors.statusbar.url.fg = "#${FG_BRIGHT}"
c.colors.statusbar.url.success.https.fg = "#${BRIGHT_GREEN}"
c.colors.statusbar.url.warn.fg = "#${BRIGHT_YELLOW}"
c.colors.statusbar.url.error.fg = "#${BRIGHT_RED}"

# Tabs
c.colors.tabs.bar.bg = "#${BG}"
c.colors.tabs.odd.bg = "#${BG}"
c.colors.tabs.odd.fg = "#${FG}"
c.colors.tabs.even.bg = "#${BG}"
c.colors.tabs.even.fg = "#${FG}"
c.colors.tabs.selected.odd.bg = "#${ACCENT}"
c.colors.tabs.selected.odd.fg = "#${BG}"
c.colors.tabs.selected.even.bg = "#${ACCENT}"
c.colors.tabs.selected.even.fg = "#${BG}"
c.colors.tabs.indicator.start = "#${BRIGHT_BLUE}"
c.colors.tabs.indicator.stop = "#${BRIGHT_GREEN}"
c.colors.tabs.indicator.error = "#${BRIGHT_RED}"

# Completion menu
c.colors.completion.fg = "#${FG}"
c.colors.completion.odd.bg = "#${BG}"
c.colors.completion.even.bg = "#${BG}"
c.colors.completion.category.bg = "#${BRIGHT_BLACK}"
c.colors.completion.category.fg = "#${BG}"
c.colors.completion.item.selected.bg = "#${ACCENT}"
c.colors.completion.item.selected.fg = "#${BG}"
c.colors.completion.item.selected.border.top = "#${ACCENT}"
c.colors.completion.item.selected.border.bottom = "#${ACCENT}"
c.colors.completion.match.fg = "#${BRIGHT_YELLOW}"

# Link hints (f key)
c.colors.hints.bg = "#${ACCENT}"
c.colors.hints.fg = "#${BG}"
c.colors.hints.match.fg = "#${BRIGHT_RED}"
c.hints.border = "1px solid #${BG}"
c.hints.radius = ${RADIUS}

# Dark mode for webpages
c.colors.webpage.preferred_color_scheme = "dark"
c.colors.webpage.bg = "#${BG}"
INNER

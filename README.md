# dotfiles

Minimal Arch Linux + SwayFX configuration with a centralized theme generator.

## Contents

- `bashrc` — Custom prompt, `clip`/`clipDB` Wayland clipboard helpers, and auto-mkdir `touch` wrapper.
- `config/theme/colors.env` — Single source of truth for fonts, corner radius, and color palette.
- `config/kitty/` — Terminal configuration (`Consolas` + generated theme).
- `config/sway/` — SwayFX keybindings, touchpad settings, and generated window borders.
- `config/waybar/` — Status bar layout and dynamic CSS importing generated theme variables.
- `local/bin/apply-theme` — Generates and reloads configs for Kitty, Fuzzel, SwayFX, Waybar, and Ly from `colors.env`.
- `local/bin/wifi-popup` & `wifi-status` — Clickable Waybar Wi-Fi module toggling `impala` and IP/SSID display.
- `system/iwlwifi.conf` — Optional Intel AX201 power-save fix.

## Usage

```bash
git clone https://github.com/Spera97/dotfiles.git ~/dotfiles
~/dotfiles/install.sh
```


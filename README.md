# LinuxConfig

My personal Linux dotfiles backup for a **Sway** + **Waybar** + **Kitty** + **Rofi** setup.

## Contents

| Directory      | Description                                   |
|----------------|-----------------------------------------------|
| `sway/`        | Sway window manager config and scripts        |
| `waybar/`      | Waybar status bar config, style, and scripts  |
| `kitty/`       | Kitty terminal emulator config                |
| `rofi/`        | Rofi launcher/powermenu themes and applets    |
| `wallpapers/`  | Collection of wallpapers                      |

## Usage

Clone the repo and symlink or copy the configs to `~/.config/`:

```bash
git clone https://github.com/angryCar80/LinuxConfig.git
ln -sf "$(pwd)/LinuxConfig/sway" ~/.config/sway
ln -sf "$(pwd)/LinuxConfig/waybar" ~/.config/waybar
ln -sf "$(pwd)/LinuxConfig/kitty" ~/.config/kitty
ln -sf "$(pwd)/LinuxConfig/rofi" ~/.config/rofi
```

## License

MIT License — see [LICENSE](LICENSE).

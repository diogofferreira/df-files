# df-files

Personal dotfiles for a Hyprland desktop on Manjaro/Arch, where every colour follows the wallpaper.

## What's here

| Path | What it is |
|---|---|
| `.config/hypr` | Hyprland (Lua config, 0.57+), hyprlock and hypridle |
| `.config/waybar`, `.config/wofi`, `.config/dunst`, `.config/wlogout` | Bar, launcher, notifications and power menu |
| `.config/kitty` | Terminal, with fixed ANSI colours so they stay readable |
| `.config/wal/templates` | pywal templates for dunst, Kvantum and the folder icons |
| `.config/gtk-*`, `.config/qt*ct`, `.config/Kvantum` | GTK and Qt theming |
| `.local/share/themes/Pywal`, `.local/share/icons/Pywal` | GTK theme and folder icons that use the pywal palette |
| `.local/bin/set-wallpaper` | Sets a wallpaper and recolours the whole desktop |
| `.local/bin/pick-wallpaper` | Tries the images in `~/Pictures/Wallpapers` live and keeps one |
| `.bash*`, `.dotfiles`, `.vimrc` | Shell and vim |
| `archive/` | Old setups, kept for reference and not installed |

## Packages

From the repositories:

```bash
sudo pacman -S --needed hyprland hyprlock hypridle waybar wofi dunst kitty awww kvantum qt5ct qt6ct \
    polkit-gnome brightnessctl playerctl wireplumber libpulse libnotify network-manager-applet blueman \
    thunar pavucontrol-qt gsimplecal jq xorg-xrdb rsync ttf-jetbrains-mono ttf-jetbrains-mono-nerd
```

From the AUR: `python-pywal16`, `waypaper-git`, `wlogout`, `flameshot-git`.

The Qt icons use `papirus-maia-icon-theme` and the cursor is `breeze-cursors`.

## Install

This overwrites existing files, so back up your own configs first.

```bash
git clone https://github.com/diogofferreira/df-files.git
cd df-files
rsync -a --exclude .git --exclude archive --exclude README.md ./ ~/
```

A few CSS and config files need absolute paths. Point them to your home folder:

```bash
grep -rlI /home/diogo ~/.config/{waybar,wofi,waypaper,gtk-4.0} ~/.local/share/themes/Pywal | xargs sed -i "s|/home/diogo|$HOME|g"
```

Before logging in to Hyprland, adapt these files to your machine:

- `.config/hypr/conf/monitor.lua`: outputs, resolutions and refresh rates
- `.config/hypr/conf/autostart.lua`: apps opened at login
- `.config/hypr/conf/keyboard.lua`: the layout is Portuguese
- `.bashrc`: expects `pyenv` and `~/.cargo/env`

Then, inside Hyprland, create the first palette:

```bash
~/.local/bin/set-wallpaper ~/Pictures/some-image.jpg
```

## Main shortcuts

| Keys | Action |
|---|---|
| `ALT + Return` | Terminal |
| `ALT + Space` | Launcher |
| `ALT + 1..0` | Go to workspace (add `SHIFT` to move the window) |
| `ALT + Q` / `ALT + F` | Close / maximise the window |
| `ALT + L` | Lock |
| `Print` | Screenshot with Flameshot |

## Wallpapers

Not included. The ones I use from Unsplash:
[Empire State](https://unsplash.com/photos/fPaCAQKkRqY),
[mountain night](https://unsplash.com/photos/0289jpHHk0o),
[crimson peaks](https://unsplash.com/photos/_HJNQCoXVkU),
[desert moon](https://unsplash.com/photos/11tSxJLa5UQ),
[forest path](https://unsplash.com/photos/5sAl6dHUHBg),
[lantern rain](https://unsplash.com/photos/Vf427or0M4o),
[purple ridges](https://unsplash.com/photos/KammgIwEHVs).

## Archive

- `archive/i3-polybar`: i3, polybar, conky and Xorg files
- `archive/hyprland-hyprlang`: the Hyprland config from before the move to Lua

## Credits

- The `Pywal` GTK theme is a recoloured version of [Catppuccin GTK](https://github.com/catppuccin/gtk), under GPL-3.0 (see its `LICENSE` file).
- The Kvantum template is based on KvAdapta by Tsu Jan, from [Kvantum](https://github.com/tsujan/Kvantum).
- The folder icons are recoloured from the [Adwaita icon theme](https://gitlab.gnome.org/GNOME/adwaita-icon-theme).

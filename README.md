# .dotfiles · `cachyos` branch

| Koda (daily driver on this machine) | Nord |
|---|---|
| ![Koda theme](assets/koda.png) | ![Nord theme](assets/desktop.png) |

**CachyOS + Hyprland on a desktop.** It's the same keyboard-driven setup as
[`main`](../../tree/main) (the ThinkPad T480 config), plus this machine's hardware
settings, a few extra app configs, and a Koda-themed login screen. It ships with
**two custom [Noctalia](https://github.com/noctalia-dev/noctalia) themes** that
recolor the whole desktop at once: **Koda**, ultra-dark and monochrome, and
**Nord**, soft and easy on the eyes. See [Themes](#themes).

| Machine | |
|---|---|
| **OS** | CachyOS (`linux-cachyos` kernel), btrfs |
| **CPU / GPU** | Intel i7-8700K on a Z390 board, NVIDIA GeForce RTX 2070 |
| **Display** | DP-3, 2560×1440 @ 400 Hz |
| **Login** | SDDM + [SilentSDDM](https://github.com/uiriansan/SilentSDDM) with a custom Koda config |

| | |
|---|---|
| **WM** | [Hyprland](https://hypr.land) (Lua config) |
| **Shell / bar** | [Noctalia](https://github.com/noctalia-dev/noctalia) v5 (not the legacy v4 `noctalia-shell`) |
| **Terminal** | [Ghostty](https://ghostty.org) + tmux |
| **Shell** | fish + [Starship](https://starship.rs) |
| **Editor** | Neovim ([LazyVim](https://www.lazyvim.org)) |
| **Fetch** | fastfetch |
| **Themes** | Nord and Koda, custom Noctalia palettes |
| **Font** | Iosevka Nerd Font |

## What this branch adds on top of `main`

- **`hypr/host.lua`:** this machine's monitor layout (DP-3 at 2560×1440 @ 400 Hz;
  any other display gets its native mode, placed to the right). On `main` this file
  is gitignored because it's per-machine. Here it's tracked.
  `hypr/hyprland.lua` loads it if it exists.
- **`sddm/`:** a Koda login screen for [SilentSDDM](https://github.com/uiriansan/SilentSDDM):
  flat `#090909` background, thin Iosevka clock, grayscale UI, with gold and red
  kept for warnings and errors. See [Login screen](#login-screen).
- **More app configs:** btop, kitty, waybar, wofi, GTK 3/4 (Catppuccin Mocha via
  nwg-look and xsettingsd), Thunar and its xfconf settings, micro, OpenRGB,
  `starship.toml` and `mimeapps.list`.

## Themes

Both themes live in `noctalia/palettes/` (`nord.json`, `koda.json`). Switching
palettes recolors everything together: the Noctalia bar, Ghostty, tmux, Hyprland
borders and Neovim, and it also sets the matching wallpaper.

```sh
noctalia msg color-scheme-set custom koda   # or: nord
```

You can also switch from Noctalia's settings: **Color scheme > Custom > nord | koda**.

- **Nord:** the Nord palette (`#2e3440` background, frost blues). Neovim uses
  `catppuccin-frappe` with this theme.
- **Koda:** near-black `#090909` with neutral grays. Color is kept for meaning:
  muted gold `#d9ba73` for warnings and soft red `#ff7676` for errors. Neovim uses
  [koda.nvim](https://github.com/oskarnurm/koda.nvim).

**How it works:** every palette switch re-renders the templates in
`noctalia/templates/`. The `theme-name` template writes `koda` or `nord` to
`~/.local/state/theme-name`. Neovim watches that file to switch colorschemes live,
and `set-wallpaper.sh` picks the wallpaper. Wallpapers aren't in this repo, so edit
the paths in `noctalia/templates/set-wallpaper.sh` to point at your own.

## Login screen

`sddm/koda.conf` is a config for [SilentSDDM](https://github.com/uiriansan/SilentSDDM)
that uses the Koda palette and Iosevka. Install the theme, then copy the config
into it and make it active:

```sh
paru -S sddm-silent-theme
sudo sh ~/.config/sddm/install-koda.sh
cd /usr/share/sddm/themes/silent && ./test.sh   # preview without logging out
```

SilentSDDM also needs these lines in `/etc/sddm.conf.d/` (for example `silent.conf`):

```ini
[General]
InputMethod=qtvirtualkeyboard
GreeterEnvironment=QML2_IMPORT_PATH=/usr/share/sddm/themes/silent/components/,QT_IM_MODULE=qtvirtualkeyboard

[Theme]
Current=silent
```

To change the look, edit `sddm/koda.conf` and re-run the install script. Package
updates keep your config. To use a wallpaper instead of the flat background, copy
it into the theme's `backgrounds/` folder (SDDM can't read your home folder) and
set `background` and `use-background-color = false`.

## Requirements

- **Iosevka Nerd Font** (or any Nerd Font). Without one, the icons in fastfetch, Starship and Neovim render as boxes.
- **Hyprland with Lua config support** (tested on 0.57). This won't load on older, `.conf`-only versions.
- **Noctalia v5**, started by Hyprland on login
- **NVIDIA proprietary drivers** for the RTX 2070. CachyOS sets them up with `chwd` during install.
- `grim`, `slurp`, `wl-clipboard` for region screenshots (`SUPER + P`)
- `wireplumber` (`wpctl`), `playerctl` for the media keys
- `thunar` and `zen-browser` are bound to keys. Swap them at the top of `hypr/hyprland.lua`.
- **Optional:** `sddm-silent-theme` (AUR) for the [login screen](#login-screen), OpenRGB (its settings are in `OpenRGB/`).
- **Different monitor?** Edit `hypr/host.lua`. With no matching output, the fallback rule uses your display's native mode.

## Keybinds worth knowing

| Keys | Action |
|---|---|
| `SUPER + Return` | Terminal |
| `SUPER + SHIFT + Return` | Floating terminal in the bottom-left corner (for screenshots) |
| `SUPER + Space` | Noctalia launcher |
| `SUPER + H/J/K/L` | Move focus (`+ SHIFT` to move the window) |
| `SUPER + V` | Toggle floating |
| `SUPER + P` | Screenshot a region to the clipboard |

## How this repo works

This repo **is** `~/.config`. Instead of symlinks or GNU Stow, `.gitignore`
ignores everything (`/*`) and re-includes only the tools I track (`!/nvim`,
`!/hypr`, ...). Apps constantly write caches, logs and login tokens into
`~/.config`, and with an allowlist none of that can be committed by accident.

**Branches:** each machine gets its own branch. `main` is the ThinkPad T480 and
`cachyos` is this desktop. Shared changes (themes, keybinds, Neovim) go on `main`
and get merged into `cachyos`, so the machine-specific files stay put.

**Noctalia:** v5 saves changes made in its settings GUI to
`~/.local/state/noctalia/settings.toml`, which is outside this repo, and that file
overrides `noctalia/config.toml`. After changing settings in the GUI, sync them
back with:

```sh
noctalia config export > ~/.config/noctalia/config.toml
```

Before committing, remove the machine-specific `[location]` and `[wallpaper]`
sections from the exported file.

**To use it:** the easiest way is to copy the folder you want. To take the whole
thing, back up your `~/.config` first, because checking out the repo will
overwrite any files that have the same names:

```sh
cd ~/.config
git init
git remote add origin https://github.com/zarekcodes/.dotfiles.git
git fetch origin
git checkout -f cachyos   # or: main, for the laptop setup
```

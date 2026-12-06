# .dotfiles

| Nord | Koda |
|---|---|
| ![Nord theme](assets/desktop.png) | ![Koda theme](assets/koda.png) |

Arch Linux + Hyprland, built around a fast, keyboard-driven coding workflow in
the terminal. It ships with **two custom [Noctalia](https://github.com/noctalia-dev/noctalia)
themes** that recolor the whole desktop at once: **Nord**, soft and easy on the eyes
for long sessions, and **Koda**, an ultra-dark monochrome theme. See [Themes](#themes).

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

This branch (`main`) is the ThinkPad T480 setup, shown on the left above. The
[`cachyos`](../../tree/cachyos) branch is a desktop (CachyOS, RTX 2070, 1440p)
running the same setup, with a few extra configs and a matching Koda login screen.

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

## Requirements

- **Iosevka Nerd Font** (or any Nerd Font). Without one, the icons in fastfetch, Starship and Neovim render as boxes.
- **Hyprland with Lua config support** (tested on 0.56). This won't load on older, `.conf`-only versions.
- **Noctalia v5**, started by Hyprland on login
- `grim`, `slurp`, `wl-clipboard` for region screenshots (`SUPER + P`)
- `wireplumber` (`wpctl`), `brightnessctl`, `playerctl` for the media and brightness keys
- `thunar` and `zen-browser` are bound to keys. Swap them at the top of `hypr/hyprland.lua`.
- **Optional:** TLP. The fastfetch battery lines read `BAT0` (internal) and `BAT1` (external), the same names TLP uses on ThinkPads with two batteries.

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
git checkout -f main
```

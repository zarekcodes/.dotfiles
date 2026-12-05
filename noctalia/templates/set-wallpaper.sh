#!/bin/sh
# Run by Noctalia after every palette switch (post_hook of the theme-name template).
# Reads which theme is active and sets the matching wallpaper on all monitors.
dir="$HOME/Pictures/Wallpapers"
case "$(cat "${XDG_STATE_HOME:-$HOME/.local/state}/theme-name")" in
    koda) wall="$dir/arch_kord_hq.jpg" ;;
    nord) wall="$dir/1-tree-tops.webp" ;;
    *) exit 0 ;;
esac
# Skip if it's already set (templates also re-render when Noctalia starts).
[ "$(noctalia msg wallpaper-get 2>/dev/null)" = "$wall" ] || noctalia msg wallpaper-set "$wall"

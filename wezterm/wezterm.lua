-- WezTerm config for the Windows gaming PC (WSL2): the koda look from this repo's
-- Ghostty setup. Colors are the same as noctalia/palettes/koda.json.
--
-- WezTerm on Windows reads its config from the Windows side. After pulling the
-- dotfiles inside WSL, copy it over (replace <you> with your Windows username):
--   cp ~/.config/wezterm/wezterm.lua /mnt/c/Users/<you>/.wezterm.lua
-- The font must be installed in Windows itself: Iosevka Nerd Font (nerdfonts.com).

local wezterm = require("wezterm")
local config = wezterm.config_builder()

-- Open straight into WSL (first installed distro).
local wsl = wezterm.default_wsl_domains()
if #wsl > 0 then
	config.default_domain = wsl[1].name
end

-- Font: same as Ghostty
config.font = wezterm.font("Iosevka Nerd Font", { weight = "Medium" })
config.font_size = 14

-- Window: same as Ghostty (0.85 opacity + blur, no padding)
config.window_background_opacity = 0.85
config.win32_system_backdrop = "Acrylic" -- Windows' blur behind the window
config.window_padding = { left = 0, right = 0, top = 0, bottom = 0 }
config.hide_tab_bar_if_only_one_tab = true -- tmux handles tabs/windows
config.use_fancy_tab_bar = false

-- Cursor: same as Ghostty
config.default_cursor_style = "SteadyBlock"
config.hide_mouse_cursor_when_typing = true

-- koda colors (noctalia/palettes/koda.json)
config.colors = {
	background = "#090909",
	foreground = "#a6a6a6",
	cursor_bg = "#c4c4c4",
	cursor_fg = "#090909",
	cursor_border = "#c4c4c4",
	selection_bg = "#1a1a1a",
	selection_fg = "#c4c4c4",
	ansi = { "#000000", "#d77a7a", "#5c5c5c", "#c9ad6b", "#707070", "#7a7a7a", "#848484", "#a6a6a6" },
	brights = { "#3d3d3d", "#ff7676", "#a6a6a6", "#d9ba73", "#b8b8b8", "#d0d0d0", "#c0c0c0", "#e0e0e0" },
	tab_bar = {
		background = "#090909",
		active_tab = { bg_color = "#1a1a1a", fg_color = "#e0e0e0" },
		inactive_tab = { bg_color = "#090909", fg_color = "#5c5c5c" },
		inactive_tab_hover = { bg_color = "#262626", fg_color = "#c4c4c4" },
		new_tab = { bg_color = "#090909", fg_color = "#5c5c5c" },
		new_tab_hover = { bg_color = "#262626", fg_color = "#c4c4c4" },
	},
}

return config

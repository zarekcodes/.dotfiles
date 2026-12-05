-- Day/night colorscheme, driven by Noctalia.
-- Noctalia renders noctalia/templates/nvim-mode into ~/.local/state/nvim/theme-mode
-- ("dark" after sunset, "light" during the day). We pick a scheme from it at startup,
-- and a file watcher switches every open Neovim live when Noctalia rewrites it.
local schemes = {
  dark = "koda", -- night: grayscale
  light = "catppuccin-frappe", -- day: still a dark theme; "light" is just Noctalia's slot name
}
local state_dir = vim.fn.stdpath("state")
local mode_file = state_dir .. "/theme-mode"

local function wanted_scheme()
  local f = io.open(mode_file, "r")
  local mode = f and f:read("l") or "dark" -- no file yet (fresh install): night theme
  if f then
    f:close()
  end
  return schemes[mode] or schemes.dark
end

local function apply()
  local name = wanted_scheme()
  if vim.g.colors_name ~= name then
    vim.cmd.colorscheme(name)
  end
end

-- Watch the directory, not the file: a writer that replaces the file (new inode)
-- would silently detach a watcher bound to the old file.
local function watch()
  local w = vim.uv.new_fs_event()
  if not w then
    return
  end
  w:start(state_dir, {}, function(err, filename)
    if not err and filename == "theme-mode" then
      vim.schedule(apply) -- libuv callback runs outside the main loop; hop back before touching the UI
    end
  end)
end

return {
  -- Night theme: koda (github.com/oskarnurm/koda.nvim), tuned the way SalarAlo runs it
  -- (github.com/SalarAlo/neovim_configuration, lua/salar/core/koda.lua).
  -- Mostly grayscale: keywords/types/operators are mid-gray, functions and strings are
  -- white, and color is kept for meaning only (diagnostics, git signs, constants).
  {
    "oskarnurm/koda.nvim",
    lazy = true,
    priority = 1000,
    opts = {
      transparent = true, -- let Ghostty's #090909 show through
      colors = {
        bg = "#090909", -- his override: darker than koda's default #101010
        line = "#1a1a1a", -- cursorline / statusline, also his override
        -- Optional, for very late sessions: koda draws functions and strings in pure
        -- #ffffff. Uncomment to take the glare off, then run :KodaFetch.
        -- func = "#d4d4d4",
        -- string = "#d4d4d4",
      },
    },
  },

  -- Day theme
  {
    "catppuccin/nvim",
    name = "catppuccin",
    lazy = true,
    opts = {
      flavour = "frappe",
      transparent_background = true,
      styles = {
        comments = { "italic" },
        keywords = { "italic" },
      },
      color_overrides = {
        frappe = { text = "#b5bfe2" }, -- dim main text one step (Frappe's subtext1)
      },
    },
  },

  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = function()
        apply()
        watch()
      end,
    },
  },
}

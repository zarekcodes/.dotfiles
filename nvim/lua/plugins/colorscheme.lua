-- Colorscheme follows the Noctalia palette (nord or koda).
-- Noctalia writes the active theme's name to ~/.local/state/theme-name on every switch
-- (noctalia/templates/theme-name). We read it at startup, and a file watcher switches
-- every open Neovim live when Noctalia rewrites it.
local schemes = {
  koda = "koda",
  nord = "catppuccin-frappe",
  dragon = "kanagawa-dragon", -- late-night dark room; set with `theme dragon` (fish)
  tokyonight = "tokyonight-storm", -- no Noctalia palette; set with `theme tokyonight` (fish)
}
local state_dir = vim.fn.fnamemodify(vim.fn.stdpath("state"), ":h") -- ~/.local/state
local theme_file = state_dir .. "/theme-name"

local function wanted_scheme()
  local f = io.open(theme_file, "r")
  local name = f and f:read("l") or "nord" -- no file yet (fresh install)
  if f then
    f:close()
  end
  return schemes[name] or schemes.nord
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
    if not err and filename == "theme-name" then
      vim.schedule(apply) -- libuv callback runs outside the main loop; hop back before touching the UI
    end
  end)
end

return {
  -- Koda theme: koda (github.com/oskarnurm/koda.nvim), tuned the way SalarAlo runs it
  -- (github.com/SalarAlo/neovim_configuration, lua/salar/core/koda.lua).
  -- Mostly grayscale: keywords/types/operators are mid-gray, functions and strings are
  -- white, and color is kept for meaning only (diagnostics, git signs, constants).
  {
    "oskarnurm/koda.nvim",
    lazy = true,
    priority = 1000,
    opts = {
      transparent = false, -- nvim draws its own #090909 background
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

  -- Nord theme (Neovim side uses Catppuccin Frappe, as before)
  {
    "catppuccin/nvim",
    name = "catppuccin",
    lazy = true,
    opts = {
      flavour = "frappe",
      transparent_background = false, -- nvim draws its own background
      styles = {
        comments = { "italic" },
        keywords = { "italic" },
      },
      color_overrides = {
        frappe = { text = "#b5bfe2" }, -- dim main text one step (Frappe's subtext1)
      },
    },
  },

  -- Kanagawa Dragon theme (rebelot/kanagawa.nvim) for late-night dark room sessions
  {
    "rebelot/kanagawa.nvim",
    lazy = true,
    priority = 1000,
    opts = {
      transparent = false, -- nvim draws its own background
      theme = "dragon",
      background = {
        dark = "dragon",
        light = "lotus",
      },
      colors = {
        theme = {
          all = {
            ui = {
              bg_gutter = "none", -- remove grey background from line numbers/signs column
            },
            diag = {
              error = "#c4746e", -- dragonRed: muted red instead of samuraiRed (#E82424)
            },
          },
        },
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

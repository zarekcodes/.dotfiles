return {
  -- Night theme: koda (github.com/oskarnurm/koda.nvim), tuned the way SalarAlo runs it
  -- (github.com/SalarAlo/neovim_configuration, lua/salar/core/koda.lua).
  -- Mostly grayscale: keywords/types/operators are mid-gray, functions and strings are
  -- white, and color is kept for meaning only (diagnostics, git signs, constants).
  {
    "oskarnurm/koda.nvim",
    lazy = false,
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

  -- Kept installed for daytime: `:colorscheme catppuccin-frappe`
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
    opts = { colorscheme = "koda" },
  },
}

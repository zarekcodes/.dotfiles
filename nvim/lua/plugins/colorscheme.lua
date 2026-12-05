return {
  {
    "catppuccin/nvim",
    name = "catppuccin",
    opts = {
      flavour = "frappe",
      transparent_background = true, -- use Ghostty's background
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
    opts = { colorscheme = "catppuccin-frappe" },
  },
}

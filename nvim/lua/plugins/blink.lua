return {
  "saghen/blink.cmp",
  opts = {
    completion = {
      menu = { auto_show = true },
      list = {
        selection = {
          preselect = false, -- nothing highlighted on open
          auto_insert = false, -- navigating doesn't touch the buffer
        },
      },
    },
    keymap = {
      preset = "default",
      ["<C-space>"] = { "show", "show_documentation", "hide_documentation" },
      ["<Tab>"] = { "select_next", "snippet_forward", "fallback" },
      ["<S-Tab>"] = { "select_prev", "snippet_backward", "fallback" },
      -- accepts only when an item is selected (preselect = false); otherwise newline
      ["<CR>"] = { "accept", "fallback" },
    },
  },
}

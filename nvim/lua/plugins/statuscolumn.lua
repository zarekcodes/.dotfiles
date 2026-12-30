-- Narrower gutter: one sign column instead of two.
-- Snacks normally draws signs | numbers | git/folds. Put git and fold signs in the
-- left column (by priority: marks, diagnostics, git, folds) and turn off the right
-- column, which snacks always pads to 2 cells even when it's empty.

-- numbers only take the room they need (default pads to 4)
vim.opt.numberwidth = 1
vim.api.nvim_create_autocmd({ "BufNew", "BufReadPre", "BufWinEnter" }, {
  callback = function(ev)
    vim.b[ev.buf].snacks_statuscolumn_right = false
  end,
})

return {
  "folke/snacks.nvim",
  opts = {
    statuscolumn = {
      left = { "mark", "sign", "git", "fold" },
      right = {},
    },
  },
}

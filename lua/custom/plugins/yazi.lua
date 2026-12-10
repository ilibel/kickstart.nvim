-- https://github.com/mikavilpas/yazi.nvim

-- More details: https://github.com/mikavilpas/yazi.nvim/issues/802
-- vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

vim.pack.add {
  'https://github.com/nvim-lua/plenary.nvim',
  'https://github.com/mikavilpas/yazi.nvim',
}

---@type YaziConfig | {}
require('yazi').setup {
  -- if you want to open yazi instead of netrw, see below for more info
  open_for_directories = false,
  keymaps = {
    show_help = '<f1>',
  },
}

-- vim.keymap.set({ 'n', 'v' }, '\\', '<cmd>Yazi<cr>', { desc = 'Open yazi at the current file' })
-- Open in the current working directory
vim.keymap.set('n', '<leader>cw', '<cmd>Yazi cwd<cr>', { desc = "Open the file manager in nvim's working directory" })
vim.keymap.set('n', '<c-up>', '<cmd>Yazi toggle<cr>', { desc = 'Resume the last yazi session' })

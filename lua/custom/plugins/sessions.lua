-- https://github.com/rmagatti/auto-session

vim.pack.add { 'https://github.com/rmagatti/auto-session' }

---@module "auto-session"
---@type AutoSession.Config
require('auto-session').setup {
  suppressed_dirs = { '~/', '~/Projects', '~/Downloads', '/' },
  -- log_level = 'debug',
}

-- Will use Telescope if installed or a vim.ui.select picker otherwise
vim.keymap.set('n', '<leader>os', '<cmd>AutoSession search<CR>', { desc = 'Session search' })
-- vim.keymap.set('n', '<leader>ws', '<cmd>SessionSave<CR>', { desc = 'Save session' })
-- vim.keymap.set('n', '<leader>wa', '<cmd>SessionToggleAutoSave<CR>', { desc = 'Toggle autosave' })

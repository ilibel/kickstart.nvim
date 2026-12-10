-- Breadcrumbs is a plugin that works with nvim-navic to provide context about your code in the winbar.
-- https://github.com/LunarVim/breadcrumbs.nvim

vim.pack.add {
  'https://github.com/SmiteshP/nvim-navic',
  'https://github.com/LunarVim/breadcrumbs.nvim',
}

require('nvim-navic').setup {
  lsp = {
    auto_attach = true,
  },
}

require('breadcrumbs').setup()

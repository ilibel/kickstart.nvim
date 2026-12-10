-- https://github.com/vim-test/vim-test (runs tests in a tmux pane via vimux)

vim.pack.add {
  'https://github.com/preservim/vimux',
  'https://github.com/vim-test/vim-test',
}

vim.g['test#strategy'] = 'vimux'

vim.keymap.set('n', '<leader>t', ':TestNearest<CR>')
vim.keymap.set('n', '<leader>T', ':TestFile<CR>')
vim.keymap.set('n', '<leader>a', ':TestSuite<CR>')
vim.keymap.set('n', '<leader>l', ':TestLast<CR>')
vim.keymap.set('n', '<leader>g', ':TestVisit<CR>')

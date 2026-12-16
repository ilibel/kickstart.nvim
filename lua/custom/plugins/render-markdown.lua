-- https://github.com/MeanderingProgrammer/render-markdown.nvim
-- <leader>tr toggles rendered view in markdown buffers
-- Requires nvim-treesitter (markdown, markdown_inline parsers), added in init.lua

vim.pack.add {
  'https://github.com/nvim-tree/nvim-web-devicons',
  { src = 'https://github.com/MeanderingProgrammer/render-markdown.nvim', version = vim.version.range '8.*' },
}

require('render-markdown').setup {
  enabled = false, -- open .md files as plain text; render on demand
  -- Keep the rendered view in normal, visual (char, line, block), command and terminal modes
  render_modes = { 'n', 'v', 'V', '\22', 'c', 't' },
  -- Don't reveal the raw text under the cursor while selecting, so the selection stays rendered
  anti_conceal = {
    disabled_modes = { 'v', 'V', '\22' },
  },
  pipe_table = {
    grid = true, -- draw a horizontal line between every body row
  },
}

vim.api.nvim_create_autocmd('FileType', {
  pattern = 'markdown',
  group = vim.api.nvim_create_augroup('custom-render-markdown', { clear = true }),
  callback = function(ev)
    vim.keymap.set('n', '<leader>tr', function() require('render-markdown').buf_toggle() end, { buf = ev.buf, desc = '[T]oggle [R]endered markdown' })
  end,
})

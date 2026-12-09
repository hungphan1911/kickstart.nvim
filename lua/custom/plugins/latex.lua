vim.g.vimtex_view_method = 'skim'
vim.g.vimtex_view_skim_sync = 1 -- PDF follows your cursor after each compile
vim.g.vimtex_view_skim_activate = 0 -- keep keyboard focus in Neovim
vim.g.vimtex_quickfix_open_on_warning = 0 -- show the error list for errors only

local group = vim.api.nvim_create_augroup('latex-overleaf', { clear = true })

-- Start continuous compilation when a LaTeX project is opened
vim.api.nvim_create_autocmd('User', {
  group = group,
  pattern = 'VimtexEventInitPost',
  callback = function() vim.fn['vimtex#compiler#start']() end,
})

-- Autosave .tex files, which triggers a recompile
vim.api.nvim_create_autocmd({ 'InsertLeave', 'TextChanged' }, {
  group = group,
  pattern = '*.tex',
  command = 'silent! update',
})

vim.pack.add { 'https://github.com/lervag/vimtex' }
vim.lsp.config('texlab', {
  settings = {
    texlab = {
      build = { onSave = false }, -- VimTeX already compiles
      chktex = { onOpenAndSave = false, onEdit = false },
    },
  },
})
vim.lsp.enable 'texlab'

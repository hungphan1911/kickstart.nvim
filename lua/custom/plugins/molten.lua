-- Set these before the plugin loads
vim.g.python3_host_prog = vim.fn.expand '~/.virtualenvs/neovim/bin/python'
vim.g.molten_virt_text_output = true
vim.g.molten_auto_open_output = false

vim.pack.add { 'https://github.com/benlubas/molten-nvim' }

local map = vim.keymap.set
map('n', '<leader>mi', '<cmd>MoltenInit<cr>', { desc = 'Start kernel' })
map('n', '<leader>ml', '<cmd>MoltenEvaluateLine<cr>', { desc = 'Run line' })
map('v', '<leader>mv', ':<C-u>MoltenEvaluateVisual<cr>gv', { desc = 'Run selection' })
map('n', '<leader>mr', '<cmd>MoltenReevaluateCell<cr>', { desc = 'Rerun cell' })
map('n', '<leader>mo', '<cmd>noautocmd MoltenEnterOutput<cr>', { desc = 'Open output' })

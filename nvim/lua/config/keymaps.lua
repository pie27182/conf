vim.keymap.set('i', '<Tab>', 'pumvisible() ? "<Down>" : "<Tab>"', { expr = true })
vim.keymap.set('i', '<S-Tab>', 'pumvisible() ? "<Up>" : "<S-Tab>"', { expr = true })
vim.keymap.set('i', '<CR>', 'pumvisible() ? "<C-Y>" : "<CR>"', { expr = true })

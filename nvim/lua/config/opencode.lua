---@type opencode.Opts
vim.g.opencode_opts = {
    server = {
        start = function()
            -- Терминал наследует cwd Neovim, экранирование аргумента не нужно
            vim.cmd('vsplit term://opencode | wincmd p')
        end,
    },
    events = {
        permissions = {
            edits = {
                enabled = true, -- side-by-side diffpatch для запросов на edit
            },
        },
    },
}

vim.keymap.set({ 'n', 'x' }, '<leader>oa', function()
    require('opencode').ask('@this: ')
end, { desc = 'OpenCode: Ask' })

vim.keymap.set({ 'n', 'x' }, '<leader>os', function()
    require('opencode').select()
end, { desc = 'OpenCode: Select prompt' })

vim.keymap.set({ 'n', 'x' }, '<leader>o', function()
    return require('opencode').operator('@this ')
end, { desc = 'OpenCode: Operator range', expr = true })

vim.keymap.set('n', '<leader>oo', function()
    return require('opencode').operator('@this ') .. '_'
end, { desc = 'OpenCode: Send line', expr = true })

vim.keymap.set('n', '<leader>ou', function()
    require('opencode').command('session.half.page.up')
end, { desc = 'OpenCode: Scroll up' })

vim.keymap.set('n', '<leader>od', function()
    require('opencode').command('session.half.page.down')
end, { desc = 'OpenCode: Scroll down' })

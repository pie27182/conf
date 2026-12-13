local group = vim.api.nvim_create_augroup('user_config', { clear = true })

vim.api.nvim_create_autocmd('FileType', {
    group = group,
    callback = function(args)
        pcall(vim.treesitter.start, args.buf)
    end,
})

vim.api.nvim_create_autocmd('TermOpen', {
    group = group,
    callback = function(args)
        vim.keymap.set('t', '<Esc>', '<C-\\><C-n>', {
            buf = args.buf,
            silent = true,
        })
    end,
})

vim.api.nvim_create_autocmd('FileType', {
    group = group,
    pattern = { 'text', 'markdown', 'tex' },
    callback = function()
        vim.opt_local.spell = true
        vim.opt_local.spelllang = 'ru,en'
        vim.opt_local.spellfile = vim.fn.expand('~/.config/nvim/spell/ru-en.utf-8.add')
    end,
})

vim.api.nvim_create_autocmd('FileType', {
    group = group,
    pattern = 'markdown',
    callback = function(args)
        local file = vim.fn.shellescape(vim.fn.expand('%'))
        local output = vim.fn.shellescape(vim.fn.expand('%:r') .. '.pdf')

        vim.bo[args.buf].makeprg = 'pandoc --read=markdown+tex_math_dollars+tex_math_single_backslash ' ..
            file .. ' -o ' .. output ..
            ' --pdf-engine=tectonic -V ' ..
            vim.fn.shellescape('mainfont=Libertinus Serif')
    end,
})

vim.api.nvim_create_autocmd('FileType', {
    group = group,
    pattern = 'c',
    callback = function(args)
        vim.bo[args.buf].makeprg = 'gcc -Wall -Wextra -Wconversion -Wsign-conversion -Wshadow %'
    end,
})

vim.api.nvim_create_autocmd('FileType', {
    group = group,
    pattern = 'cpp',
    callback = function(args)
        vim.bo[args.buf].makeprg = 'g++ -g $CXXFLAG %'
    end,
})

vim.api.nvim_create_autocmd('FileType', {
    group = group,
    pattern = 'python',
    callback = function(args)
        vim.bo[args.buf].makeprg = 'python %'
    end,
})

vim.api.nvim_create_autocmd('FileType', {
    group = group,
    pattern = 'tex',
    callback = function(args)
        vim.bo[args.buf].makeprg = 'tectonic %' -- 'latexmk -pdf -aux-directory=/tmp/ %'
    end,
})

--- Variant of indentation settings without ~/.editorconfig:
-- vim.api.nvim_create_autocmd('FileType', {
--   pattern = { 'html', 'markdown', 'tex', 'json', 'jsonc', 'kdl', 'css', 'lua', 'sql' },
--   callback = function()
--     vim.bo.shiftwidth = 2
--     vim.bo.tabstop = 2
--   end,
-- })

vim.api.nvim_create_autocmd('LspAttach', {
    group = group,
    callback = function(args)
        local client = vim.lsp.get_client_by_id(args.data.client_id)
        if not client then return end

        if client:supports_method(vim.lsp.protocol.Methods.textDocument_inlineCompletion, args.buf) then
            vim.lsp.inline_completion.enable(true, { bufnr = args.buf })

            vim.keymap.set('i', '<C-F>', vim.lsp.inline_completion.get, {
                desc = 'LSP: accept inline completion',
                buf = args.buf,
            })

            vim.keymap.set('i', '<C-G>', vim.lsp.inline_completion.select, {
                desc = 'LSP: switch inline completion',
                buf = args.buf,
            })
        end
    end,
})

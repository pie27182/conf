-- vim.o.autocomplete = true
vim.o.autoread = true
vim.o.clipboard = 'unnamedplus'
vim.o.cursorline = true
vim.o.cursorlineopt = 'number'
-- vim.o.foldexpr = 'v:lua.vim.treesitter.foldexpr()'
vim.o.foldlevel = 999
vim.o.foldmethod = 'expr'
vim.o.foldtext = ''
-- vim.o.grepprg = 'rg --vimgrep --no-messages --smart-case'
vim.o.ignorecase = true
vim.o.langmap = [=[ЁЙЦУКЕНГШЩЗХЪФЫВАПРОЛДЖЭЯЧСМИТЬБЮ;~QWERTYUIOP{}ASDFGHJKL:\"ZXCVBNM<>,ёйцукенгшщзхъфывапролджэячсмитьбю;`qwertyuiop[]asdfghjkl\;'zxcvbnm\,.]=]
vim.o.lazyredraw = true
vim.o.linebreak = true
vim.o.number = true
vim.o.numberwidth = 3
vim.o.relativenumber = true
vim.o.scrolloff = 5
vim.o.smartcase = true
vim.o.smoothscroll = true
vim.o.splitright = true
vim.o.swapfile = false
vim.o.termguicolors = true
vim.o.updatetime = 1600
vim.o.confirm = true
-- NOTE: ~/.editorconfig used because of that, these settings are commented out.
-- vim.o.expandtab = true
-- vim.o.shiftwidth = 4
-- vim.o.tabstop = 4

-- vim.o.complete = "o,.,w,b,u,t,kspell"
-- vim.opt.complete:remove { 't' }
vim.opt.completeopt = { 'menu', 'menuone', 'noselect', 'fuzzy' }
vim.opt.dictionary:append('~/download/russian.utf-8')
vim.opt.guicursor:append('t:block-blinkon0-blinkoff0')
vim.opt.nrformats:append('blank')
vim.opt.path:append { '**' }
vim.opt.wildoptions:append('fuzzy')
-- vim.opt.runtimepath:append('/usr/share/tree-sitter')

vim.g.netrw_banner = 0
vim.g.netrw_liststyle = 3
-- vim.g.netrw_scp_cmd = "scp -O"

vim.cmd('syntax off')
vim.cmd('silent detach!')
vim.cmd.colorscheme('gruv1')

vim.pack.add {
    'https://github.com/neovim/nvim-lspconfig',
    'https://github.com/nickjvandyke/opencode.nvim',
}

-- vim.cmd.packadd('cfilter')
vim.cmd.packadd('nohlsearch')
vim.cmd.packadd('nvim.difftool')
vim.cmd.packadd('nvim.undotree')

require('vim._core.ui2').enable {}

vim.lsp.enable({
    'lua_ls', 'clangd', 'ty', 'ruff', 'sqls', 'texlab', 'rust_analyzer', 'jdtls',
    'copilot',
})

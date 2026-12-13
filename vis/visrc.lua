require('vis')

local has_plug, plug = pcall(require, 'plugins/vis-plug')
if has_plug then
    plug.init({
        { 'milhnl/vis-editorconfig-options' },
        { url = 'https://codeberg.org/muhq/vis-lspc', alias = 'lspc' },
        { 'w0x7y/vis-cursorshape', alias = 'cursorshape' },
    }, true)
end

local cursorshape = has_plug and plug.plugins.cursorshape
if cursorshape then
    cursorshape.shapes[vis.modes.VISUAL] = 2
    cursorshape.shapes[vis.modes.VISUAL_LINE] = 2
end

local lspc = has_plug and plug.plugins.lspc

if lspc then
    lspc.highlight_diagnostics = 'range'
    lspc.diagnostic_styles = {
        error = 'fore:#fb4934,underlined',
        warning = 'fore:#fe8019,underlined',
        information = 'fore:#8ec07c,underlined',
        hint = 'fore:#83a598,underlined',
    }
    lspc.universal_root_globs = { '.git', '.hg' }

    lspc.ls_map.sql = { name = 'sqls', cmd = 'sqls' }
    lspc.ls_map.tex = { name = 'texlab', cmd = 'texlab' }
end

vis.events.subscribe(vis.events.INIT, function()
    vis:command('set ignorecase')
    vis:command('set escdelay 50')
    vis:command('set theme gruv1')
    vis:command([=[langmap ЁЙЦУКЕНГШЩЗХЪФЫВАПРОЛДЖЭЯЧСМИТЬБЮ '~QWERTYUIOP{}ASDFGHJKL:"ZXCVBNM<>']=])
    vis:command([=[langmap ёйцукенгшщзхъфывапролджэячсмитьбю "`qwertyuiop[]asdfghjkl;'zxcvbnm,."]=])
end)

vis.events.subscribe(vis.events.WIN_OPEN, function()
    vis:command('set numbers')
    vis:command('set relativenumbers')
    vis:command('set cursorline')
    vis:command('set autoindent')
    vis:command('set breakat " \t!@*-+;:,./?"')
end)


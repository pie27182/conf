-- ~/.config/vis/themes/gruv1.lua
-- Minimal gruv1: only the colors used by code + UI.
local lexers = vis.lexers
require('themes/base-16')

local c = {
  fg='#ebdbb2', gray='#928374', red='#fb4934', green='#b8bb26',
  yellow='#fabd2f', blue='#83a598', purple='#d3869b', aqua='#8ec07c',
  orange='#fe8019', bg='#3c3836', sel='#665c54', dark='#1c1c1c',
}
local function fg(x) return 'fore:' .. x end

-- code
lexers.STYLE_DEFAULT      = 'fore:' .. c.fg .. ',back:default'
lexers.STYLE_COMMENT      = fg(c.gray)
lexers.STYLE_CONSTANT     = fg(c.purple)
lexers.STYLE_NUMBER       = lexers.STYLE_CONSTANT
lexers.STYLE_STRING       = fg(c.green)
lexers.STYLE_CHARACTER    = lexers.STYLE_STRING
lexers.STYLE_FUNCTION     = lexers.STYLE_STRING
lexers.STYLE_DEFINITION   = lexers.STYLE_FUNCTION
lexers.STYLE_IDENTIFIER   = lexers.STYLE_DEFAULT
lexers.STYLE_VARIABLE     = lexers.STYLE_DEFAULT
lexers.STYLE_ATTRIBUTE    = lexers.STYLE_DEFAULT
lexers.STYLE_KEYWORD      = fg(c.red)
lexers.STYLE_ERROR        = lexers.STYLE_KEYWORD
lexers.STYLE_OPERATOR     = fg(c.aqua)
lexers.STYLE_PREPROCESSOR = lexers.STYLE_OPERATOR
lexers.STYLE_TYPE         = fg(c.yellow)
lexers.STYLE_CLASS        = lexers.STYLE_TYPE
lexers.STYLE_TAG          = fg(c.orange)
lexers.STYLE_LABEL        = lexers.STYLE_KEYWORD
lexers.STYLE_REGEX        = lexers.STYLE_STRING
lexers.STYLE_EMBEDDED     = fg(c.orange)

lexers.STYLE_CONSTANT_BUILTIN = lexers.STYLE_CONSTANT
lexers.STYLE_VARIABLE_BUILTIN = lexers.STYLE_VARIABLE
lexers.STYLE_FUNCTION_BUILTIN = lexers.STYLE_FUNCTION
lexers.STYLE_FUNCTION_METHOD  = lexers.STYLE_FUNCTION

-- UI
lexers.STYLE_LINENUMBER        = fg(c.gray)
lexers.STYLE_LINENUMBER_CURSOR = fg(c.yellow)
lexers.STYLE_CURSOR            = 'fore:' .. c.dark .. ',back:' .. c.fg
lexers.STYLE_CURSOR_PRIMARY    = lexers.STYLE_CURSOR
lexers.STYLE_CURSOR_LINE       = ''
lexers.STYLE_SELECTION         = 'back:' .. c.sel .. ',keep_attribute'
lexers.STYLE_STATUS            = 'back:' .. c.bg
lexers.STYLE_STATUS_FOCUSED    = 'back:' .. c.bg .. ',fore:' .. c.blue .. ',bold'
lexers.STYLE_SEPARATOR         = fg(c.gray)
lexers.STYLE_EOF               = fg(c.gray)
lexers.STYLE_WHITESPACE        = fg(c.gray)
lexers.STYLE_COLOR_COLUMN      = ''
lexers.STYLE_ERROR_INDENT      = ''

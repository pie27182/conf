-- Appearance: Gruvbox Dark
border_active = 0xffb8bb26  -- Gruvbox green
border_normal = 0xff3c3836  -- Gruvbox dark gray
border_width  = 2
border_active_outer = 0xff3c3836
border_normal_outer = 0xff3c3836
border_width_outer  = 8

motion_throttle_hz = 85

-- Applications
terminal = "footclient"
menu     = "/home/John/.local/bin/neumenu_run"
browser  = "firefox"

autostart = {
    "/home/John/.local/bin/slgro-session-start",
}

binds = {
    -- Applications (niri-like)
    { mods="MOD4",      key="Return", action="spawn", arg=terminal },
    { mods="MOD4",      key="d",      action="spawn", arg=menu },
    { mods="MOD4|SHFT", key="b",      action="spawn", arg=browser },
    -- Chawan and mail
    { mods="MOD4|SHFT", key="c",      action="spawn", arg="/home/John/.local/bin/chawan-run" },
    { mods="MOD4|SHFT", key="m",      action="spawn", arg="/home/John/.local/bin/aerc-run" },

    -- Windows
    { mods="MOD4",      key="q",      action="kill" },
    { mods="MOD4|SHFT", key="e",      action="quit" },
    { mods="MOD4",      key="f",      action="fullscreen" },
    { mods="MOD4|SHFT", key="f",      action="fullscreen" },
    { mods="MOD4",      key="c",      action="center" },
    { mods="MOD4",      key="Tab",    action="focus_next" },
    -- slgro has no directional focus; Tab cycles windows.

    -- Move window: Super + H/J/K/L (no arrows)
    { mods="MOD4", key="h", action="move_x", arg=-75 },
    { mods="MOD4", key="j", action="move_y", arg=75 },
    { mods="MOD4", key="k", action="move_y", arg=-75 },
    { mods="MOD4", key="l", action="move_x", arg=75 },

    -- Resize like niri: Super + -/= width, Super + Shift + -/= height
    { mods="MOD4",      key="minus", action="resize_width",  arg=-50 },
    { mods="MOD4",      key="equal", action="resize_width",  arg=50 },
    { mods="MOD4|SHFT", key="minus", action="resize_height", arg=-50 },
    { mods="MOD4|SHFT", key="equal", action="resize_height", arg=50 },

    -- Snap window: Super + Shift + H/J/K/L
    { mods="MOD4|SHFT", key="h", action="snap_left" },
    { mods="MOD4|SHFT", key="j", action="snap_bottom" },
    { mods="MOD4|SHFT", key="k", action="snap_top" },
    { mods="MOD4|SHFT", key="l", action="snap_right" },

    -- Screenshots: Print = full, Super+Shift+S = area (chum)
    { mods="",          key="Print",     action="spawn", arg="/home/John/.local/bin/slgro-screenshot" },
    { mods="MOD4|SHFT", key="s",         action="spawn", arg="/home/John/.local/bin/slgro-screenshot-select" },

    -- Workspaces: Super + 1..9
    { mods="MOD4", key="1", action="workspace_goto", arg=1 },
    { mods="MOD4", key="2", action="workspace_goto", arg=2 },
    { mods="MOD4", key="3", action="workspace_goto", arg=3 },
    { mods="MOD4", key="4", action="workspace_goto", arg=4 },
    { mods="MOD4", key="5", action="workspace_goto", arg=5 },
    { mods="MOD4", key="6", action="workspace_goto", arg=6 },
    { mods="MOD4", key="7", action="workspace_goto", arg=7 },
    { mods="MOD4", key="8", action="workspace_goto", arg=8 },
    { mods="MOD4", key="9", action="workspace_goto", arg=9 },

    -- Move window to workspace: Super + Shift + 1..9
    { mods="MOD4|SHFT", key="1", action="workspace_moveto", arg=1 },
    { mods="MOD4|SHFT", key="2", action="workspace_moveto", arg=2 },
    { mods="MOD4|SHFT", key="3", action="workspace_moveto", arg=3 },
    { mods="MOD4|SHFT", key="4", action="workspace_moveto", arg=4 },
    { mods="MOD4|SHFT", key="5", action="workspace_moveto", arg=5 },
    { mods="MOD4|SHFT", key="6", action="workspace_moveto", arg=6 },
    { mods="MOD4|SHFT", key="7", action="workspace_moveto", arg=7 },
    { mods="MOD4|SHFT", key="8", action="workspace_moveto", arg=8 },
    { mods="MOD4|SHFT", key="9", action="workspace_moveto", arg=9 },

    -- Media keys (niri-like)
    { mods="", key="XF86AudioRaiseVolume", action="spawn", arg="/home/John/.local/bin/vol-up" },
    { mods="", key="XF86AudioLowerVolume", action="spawn", arg="/home/John/.local/bin/vol-down" },
    { mods="", key="XF86AudioMute",        action="spawn", arg="/home/John/.local/bin/vol-mute" },
    { mods="", key="XF86AudioMicMute",     action="spawn", arg="/home/John/.local/bin/mic-mute" },
    { mods="", key="XF86MonBrightnessUp",   action="spawn", arg="/home/John/.local/bin/bright-up" },
    { mods="", key="XF86MonBrightnessDown", action="spawn", arg="/home/John/.local/bin/bright-down" },
}

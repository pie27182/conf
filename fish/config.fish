if status is-login
    and test (tty) = /dev/tty1
    and not set -q NIRI_RUNNING
    and not set -q DISPLAY
    and not set -q WAYLAND_DISPLAY

    # Start niri on the second VT.
    set -gx NIRI_RUNNING 1
    set -gx XDG_SESSION_TYPE wayland
    set -gx XDG_CURRENT_DESKTOP niri

    exec niri-session
end

# if status is-login
#     and test (tty) = /dev/tty1
#     and not set -q DISPLAY
#     and not set -q WAYLAND_DISPLAY
#     # Session
#     set -gx XDG_SESSION_TYPE wayland
#     set -gx XDG_CURRENT_DESKTOP slgro
#     # Keyboard
#     set -gx XKB_DEFAULT_RULES evdev
#     set -gx XKB_DEFAULT_MODEL pc105
#     set -gx XKB_DEFAULT_LAYOUT us,ru
#     set -gx XKB_DEFAULT_OPTIONS grp:caps_toggle
#     # Cursor
#     set -gx XCURSOR_THEME Gruvbox-Plus-Dark
#     set -gx XCURSOR_SIZE 32
#     # Use the systemd user bus so mako/portals/systemd services agree.
#     set -q DBUS_SESSION_BUS_ADDRESS; or set -gx DBUS_SESSION_BUS_ADDRESS "unix:path=$XDG_RUNTIME_DIR/bus"
#     # Start compositor on the first VT.
#     exec $HOME/.local/bin/slgro-session-run
# end

set -gx SYSTEMD_PAGER ""
set -gx TERMINAL footclient
set -gx MANPAGER "nvim +Man!"
set -gx SSH_AUTH_SOCK "$XDG_RUNTIME_DIR/ssh-agent.socket"
set -gx ANDROID_HOME /opt/android-sdk

fish_add_path $HOME/.local/bin
fish_add_path $HOME/.npm-global/bin
fish_add_path $ANDROID_HOME/cmdline-tools/latest/bin
fish_add_path $ANDROID_HOME/build-tools/33.0.2

if status is-interactive
    set -g fish_greeting

    alias ls='ls --color=auto'
    alias grep='grep --color=auto'
    alias run0='run0 --background='

    # if type -q carapace
    #     set -gx CARAPACE_BRIDGES 'zsh,fish,bash,inshellisense'
    #     carapace _carapace | source
    # end
end

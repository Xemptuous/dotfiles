# uwsm check may-start
# if test $status -eq 0
#     exec uwsm start hyprland.desktop
# end
if test (tty) = /dev/tty1
    #sway
    start-hyprland
end

set fish_greeting

source ~/.creds.sh
source ~/.config/fish/exports.fish
source ~/.config/fish/aliases.fish

# man colors
set -g man_blink -o red
set -g man_bold -o blue
set -g man_standout -b black red
set -g man_underline -u red

# hydro prompt colors
set --global hydro_color_git $fish_color_host_remote
#set --global hydro_color_pwd 7287fd
set --global hydro_multiline true

# valgrind fix
set -x DEBUGINFOD_URLS "https://debuginfod.archlinux.org"

# set -gx LS_COLORS "$(vivid generate solarized-dark)"
# set -gx LS_COLORS "$(vivid generate tokyonight-moon)"
# set -gx LS_COLORS "$(vivid generate catppuccin-frappe)"

# Commands to run in interactive sessions can go here
if status is-interactive
    # pyenv
    set -Ux PYENV_ROOT $HOME/.pyenv
    fish_add_path $HOME/.local/bin
    fish_add_path $HOME/go/bin
    fish_add_path $HOME/Git/Nim/bin/
    fish_add_path $HOME/.local/share/nvim/mason/bin
    fish_add_path $HOME/.cargo/bin/

    if type -q pyenv
        fish_add_path $PYENV_ROOT/bin
        pyenv init - | source
    end

    # fish_vi_key_bindings

    # set fish_cursor_default block
    # set fish_cursor_replace_one underscore
    # set fish_cursor_replace underscore
    # set fish_cursor_external block # line
    # set fish_cursor_visual block
    # set fish_cursor_visual block # line
    set fish_cursor_insert block # line
    # fish_default_key_bindings -M insert
    # fish_vi_key_bindings --no-erase insert
    # bind --mode insert jk 'if commandline -P; commandline -f cancel; else; set fish_bind_mode default; commandline -f backward-char force-repaint; end'
    zoxide init fish | source
end

# BEGIN opam configuration
# This is useful if you're using opam as it adds:
#   - the correct directories to the PATH
#   - auto-completion for the opam binary
# This section can be safely removed at any time if needed.
test -r '/home/xempt/.opam/opam-init/init.fish' && source '/home/xempt/.opam/opam-init/init.fish' >/dev/null 2>/dev/null; or true
# END opam configuration

# pnpm
set -gx PNPM_HOME "/home/xempt/.local/share/pnpm"
if not string match -q -- $PNPM_HOME $PATH
  set -gx PATH "$PNPM_HOME" $PATH
end
# pnpm end

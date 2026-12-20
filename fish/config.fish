# The following lines were added by Docker Desktop to add commands to your PATH.
set -gx PATH "$HOME/.docker/bin" "$PATH"
# End of Docker Desktop section.

if status is-interactive
    # Commands to run in interactive sessions can go here
end

export GPG_TTY=$(tty)

# Setting PATH for Python 3.11
set -x PATH "/Library/Frameworks/Python.framework/Versions/3.11/bin" "$PATH"

# Setting PATH for Python 3.12
set -x PATH "/Library/Frameworks/Python.framework/Versions/3.12/bin" "$PATH"

set -x PATH "$HOME/Library/Python/3.12/bin" "$PATH"

set -x LIBRARY_PATH "$LIRBARY_PATH" "$(brew --prefix)/lib" "/Library/Developer/CommandLineTools/SDKs/MacOSX.sdk/usr/lib"
set -x CPATH "/usr/local/include":"$(brew --prefix)/include":"$CPATH"
set -q GHCUP_INSTALL_BASE_PREFIX[1]; or set GHCUP_INSTALL_BASE_PREFIX $HOME ; set -gx PATH $HOME/.cabal/bin $PATH $HOME/.ghcup/bin # ghcup-env

set -gx LDFLAGS "-L/opt/homebrew/opt/bison/lib"

set -x EDITOR "nvim"
set -x MANPAGER "nvim +Man!"

# opam configuration
source $HOME/.opam/opam-init/init.fish > /dev/null 2> /dev/null; or true

# Emulates vim's cursor shape behavior
set fish_cursor_default block
set fish_cursor_insert line
set fish_cursor_replace_one underscore
set fish_cursor_replace underscore
set fish_cursor_external line
set fish_cursor_visual block

# set -gx BAT_THEME OneHalfLight
set -gx BAT_THEME Coldark-Dark



set -g __fish_git_prompt_show_informative_status true
set -g __fish_git_prompt_hide_untrackedfiles true

set -g __fish_git_prompt_color_branch red
set -g __fish_git_prompt_showupstream "informative"
set -g __fish_git_prompt_char_upstream_ahead "↑"
set -g __fish_git_prompt_char_upstream_behind "↓"
set -g __fish_git_prompt_char_upstream_prefix ""

set -g __fish_git_prompt_char_stagedstate "●"
set -g __fish_git_prompt_char_dirtystate "✚"
set -g __fish_git_prompt_char_untrackedfiles "…"
set -g __fish_git_prompt_char_conflictedstate "✖"
set -g __fish_git_prompt_char_cleanstate "✔"

set -g __fish_git_prompt_color_dirtystate blue
set -g __fish_git_prompt_color_stagedstate yellow
set -g __fish_git_prompt_color_invalidstate red
set -g __fish_git_prompt_color_untrackedfiles $fish_color_normal
set -g __fish_git_prompt_color_cleanstate green


fish_vi_cursor
fish_vi_key_bindings

# Setting PATH for Python 3.12
# The original version is saved in /Users/ibby/.config/fish/config.fish.pysave
set -x PATH "/Library/Frameworks/Python.framework/Versions/3.12/bin" "$PATH"
set -x PATH "$HOME/.nvm/versions/node/v22.14.0/bin" "$PATH"

set -gx FZF_DEFAULT_OPTS '
           --color=fg:#000000,fg+:#262626,bg:#ffffff,bg+:#bcb6b6
           --color=hl:#5f87af,hl+:#5fd7ff,info:#afaf87,marker:#87ff00
           --color=prompt:#d7005f,spinner:#af5fff,pointer:#af5fff,header:#87afaf
           --color=gutter:#bcb6b6,border:#262626,label:#aeaeae,query:#343434
           --preview-window="border-sharp" --prompt="> " --marker=">" --pointer="◆"
           --separator="" --scrollbar="│" --info="default" --preview "bat --color=always {}" --preview-window \'~3\''
export FZF_ALT_C_OPTS="--preview 'tree -C {} | head -200'"

alias dev "cd ~/stuff/dev"
alias school "cd ~/stuff/school/RMIT/year3"

# FIXME: i'm fairly sure nix-darwin is somehow messing with the fish_user_paths variable using global instead of universal and that is breaking fish_add_path as that only updates the global variable.

zoxide init fish | source
pyenv init - fish | source


# >>> conda initialize >>>
# !! Contents within this block are managed by 'conda init' !!
if test -f /opt/anaconda3/bin/conda
    eval /opt/anaconda3/bin/conda "shell.fish" "hook" $argv | source
else
    if test -f "/opt/anaconda3/etc/fish/conf.d/conda.fish"
        . "/opt/anaconda3/etc/fish/conf.d/conda.fish"
    else
        set -x PATH "/opt/anaconda3/bin" $PATH
    end
end
# <<< conda initialize <<<


# uv
# fish_add_path "$HOME/.local/bin"

# pnpm
set -gx PNPM_HOME "$HOME/Library/pnpm"
if not string match -q -- $PNPM_HOME $PATH
  set -gx PATH "$PNPM_HOME" $PATH
end
# pnpm end

# Added by `rbenv init` on Wed  5 Aug 2026 20:53:01 AEST
status --is-interactive; and rbenv init - --no-rehash fish | source

# Keep vi-mode redraws in Fish without launching an external prompt renderer.
if status is-interactive
    function fish_prompt
        set_color FC4DFF
        printf '%s' (prompt_pwd -d 1 -D 3)
        set_color green
        if test "$fish_bind_mode" = default
            printf ' ❮ '
        else
            printf ' ❯ '
        end
        set_color normal
    end

    function fish_right_prompt; end
end

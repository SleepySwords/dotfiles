# Interactive environment migrated from Fish.
export EDITOR=nvim
export MANPAGER='nvim +Man!'
export BAT_THEME=Coldark-Dark
export dev="$HOME/stuff/dev"
export notes="$HOME/Library/Mobile Documents/iCloud~md~obsidian/Documents/"
export PYENV_ROOT="${PYENV_ROOT:-$HOME/.pyenv}"
export PNPM_HOME="${PNPM_HOME:-$HOME/Library/pnpm}"
export NVM_DIR="${NVM_DIR:-$HOME/.nvm}"

if [[ -d /opt/homebrew/lib ]]; then
  export LIBRARY_PATH="/opt/homebrew/lib:/Library/Developer/CommandLineTools/SDKs/MacOSX.sdk/usr/lib${LIBRARY_PATH:+:$LIBRARY_PATH}"
  export CPATH="/usr/local/include:/opt/homebrew/include${CPATH:+:$CPATH}"
  export LDFLAGS="-L/opt/homebrew/opt/bison/lib${LDFLAGS:+ $LDFLAGS}"
fi

# Manager hooks add their own entries; keep the startup PATH's precedence.
_fish_startup_path=("${path[@]}")
[[ ! -r $HOME/.opam/opam-init/init.zsh ]] || source "$HOME/.opam/opam-init/init.zsh"
[[ ! -r $NVM_DIR/nvm.sh ]] || source "$NVM_DIR/nvm.sh" --no-use
(( $+commands[pyenv] )) && eval "$(pyenv init - zsh)"

# Make activation available without automatically activating Conda's base env.
if [[ -x /opt/anaconda3/bin/conda ]]; then
  if _conda_zsh_hook=$(CONDA_AUTO_ACTIVATE=false /opt/anaconda3/bin/conda shell.zsh hook); then
    eval "$_conda_zsh_hook"
  fi
  unset _conda_zsh_hook
fi
(( $+commands[rbenv] )) && eval "$(rbenv init - --no-rehash zsh)"
typeset -gU PATH path
path=("${_fish_startup_path[@]}" "${path[@]}")
unset _fish_startup_path
(( $+commands[zoxide] )) && eval "$(zoxide init zsh)"

alias dev='cd -- "$dev"'
alias school='cd -- "$HOME/stuff/school/RMIT/year3"'
alias dtd='dotodo'
alias la='eza -la'
alias nvim6='/usr/local/bin/nvim6/bin/nvim'
alias r='ranger'

# Let Yazi hand its final directory back to the current shell.
function y() {
  local tmp target status_code
  tmp=$(mktemp -t 'yazi-cwd.XXXXXX') || return
  {
    command yazi "$@" --cwd-file="$tmp"
    status_code=$?
    target=$(<"$tmp")
    if [[ -n $target && $target != "$PWD" ]]; then
      builtin cd -- "$target" || return
    fi
    return $status_code
  } always {
    command rm -f -- "$tmp"
  }
}

export FZF_DEFAULT_OPTS="
  --color=fg:#000000,fg+:#262626,bg:#ffffff,bg+:#bcb6b6
  --color=hl:#5f87af,hl+:#5fd7ff,info:#afaf87,marker:#87ff00
  --color=prompt:#d7005f,spinner:#af5fff,pointer:#af5fff,header:#87afaf
  --color=gutter:#bcb6b6,border:#262626,label:#aeaeae,query:#343434
  --prompt='> ' --marker='>' --pointer='◆' --separator='' --scrollbar='│'
  --info=default --preview 'bat --color=always {}' --preview-window=border-sharp,~3"
export FZF_ALT_C_OPTS="--preview 'tree -C {} | head -200'"
if [[ -t 0 ]] && (( $+commands[fzf] )); then
  source <(fzf --zsh)
  bindkey -M viins 'ç' fzf-cd-widget
  bindkey -M vicmd 'ç' fzf-cd-widget
fi
if (( $+commands[copilot] )); then
  source <(copilot completion zsh)
fi

if (( $+commands[starship] )); then
  eval "$(starship init zsh)"

  # Like transient.fish, leave only the status-colored arrow on past prompts.
  autoload -Uz add-zle-hook-widget
  function _fish_transient_prompt() {
    [[ $CONTEXT == start && -n $BUFFER ]] || return 0
    local saved_prompt=$PROMPT saved_rprompt=$RPROMPT
    PROMPT='%F{green}❯%f '
    (( ${STARSHIP_CMD_STATUS:-0} == 0 )) || PROMPT='%F{red}❯%f '
    RPROMPT=''
    zle reset-prompt
    PROMPT=$saved_prompt RPROMPT=$saved_rprompt
  }
  add-zle-hook-widget line-finish _fish_transient_prompt
fi

if [[ -t 0 && -t 1 ]]; then
  print -P '%F{red}Time to write some bad code!!%f'
  print -P 'The time is %F{yellow}%D{%H:%M:%S}%f'
fi

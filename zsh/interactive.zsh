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
alias t='kc -n main'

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


function adjust() {
  local component
  local -a rgb=()
  for component in $@; do
    a=($(((128 - $component))))
    rgb+=($(($component + $a * 3 / 10 )))
  done

  printf "#%02x%02x%02x\n" $rgb[@]
}

function terminal_colour() {
  local response=""
  local -a rgb=()
  local prefix=$'\e]'"$1;rgb:"

  printf "\e]%s;?\a" "$1" > /dev/tty
  while read -r -s -k 1 -t 0.2 char; do
      [[ $char == $'\a' || $char == $'\\' ]] && break
      response+="$char"
  done
  # Removes the ESC if present when OSC uses ST termination
  response=${response%$'\e'}

  [[ $response == "$prefix"* ]] || return 1

  colour=${response#"$prefix"}
  splits=(${(@s:/:)colour})

  local component
  for component in $splits[@]; do
    rgb+=($(( 255 * 16#$component / (16**${#component} - 1) )))
  done

  printf $(adjust "$rgb[@]")
}

() {
  if [[ -n $FZF_DEFAULT_OPTS ]]; then
    return 1
  fi

  FZF_DEFAULT_OPTS="
  --prompt='> ' --marker='>' --pointer='◆' --separator='' --scrollbar='│'
  --info=default --preview 'bat --color=always {}' --preview-window=border-sharp,~3"

  () {
    local old bg fg

    old=$(stty -g < /dev/tty) || return 1

    {
      stty raw -echo min 0 time 5 < /dev/tty || return 1

      if bg=$(terminal_colour 11) && fg=$(terminal_colour 10); then
        FZF_DEFAULT_OPTS+="
        --color=bg+:$bg,fg+:$fg"
      fi
    } always {
      stty "$old" < /dev/tty
    }
  }

  export FZF_DEFAULT_OPTS
}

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

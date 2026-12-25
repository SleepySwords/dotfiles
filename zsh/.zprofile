# Set PATH, MANPATH, etc., for Homebrew.
eval "$(/opt/homebrew/bin/brew shellenv)"

eval "$(/usr/local/bin/brew shellenv)"

# Restore Fish's command precedence after Homebrew updates PATH.
source -- "$ZDOTDIR/path.zsh"

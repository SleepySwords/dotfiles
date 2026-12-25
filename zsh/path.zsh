# Fish PATH precedence, without duplicate entries or macOS-generated paths.
# Keep the inherited PATH as a fallback for system and session-specific entries.
export PNPM_HOME="${PNPM_HOME:-$HOME/Library/pnpm}"
typeset -gU path
path=(
  "$HOME/.rbenv/shims"
  "$PNPM_HOME"
  /opt/anaconda3/condabin
  "$HOME/.pyenv/shims"
  "$HOME/.nvm/versions/node/v22.14.0/bin"
  /Library/Frameworks/Python.framework/Versions/3.12/bin
  "$HOME/.opam/flambda-enabled/bin"
  "$HOME/.cabal/bin"
  "$HOME/Library/Python/3.12/bin"
  /Library/Frameworks/Python.framework/Versions/3.11/bin
  "$HOME/.docker/bin"
  "$HOME/.config/scripts"
  "/etc/profiles/per-user/${USER:-$USERNAME}/bin"
  /run/current-system/sw/bin
  "$HOME/flutter/flutter/bin"
  "$HOME/flutter/flutter"
  "$HOME/.rubies/ruby-3.2.0"
  /opt/homebrew/opt/bison/bin
  "$HOME/.local/bin"
  /nix/var/nix/profiles/default/bin
  /Library/Frameworks/Python.framework/Versions/3.13/bin
  "$HOME/.elan/bin"
  /opt/homebrew/opt/llvm@18/bin
  /opt/homebrew/opt/llvm@16/bin
  "$HOME/.local/share/nvim/mason/packages/lua-language-server"
  /opt/homebrew/opt/llvm@12/bin
  /opt/homebrew/opt/qt@5/bin
  /opt/homebrew/opt/llvm/bin
  "$HOME/.cargo/bin"
  /opt/homebrew/bin
  /usr/bin /bin /usr/sbin /sbin
  /usr/local/share/dotnet
  "$HOME/.dotnet/tools"
  /Applications/kitty.app/Contents/MacOS
  "$HOME/.ghcup/bin"
  "$HOME/.rubies/ruby-3.2.0/bin"
  /usr/local/go/bin
  /usr/local/bin
  /opt/local/bin
  /Library/TeX/texbin
  "${path[@]}"
)
export PATH

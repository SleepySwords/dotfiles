[[ -n "${TMUX+set}" ]] && SESSION=$(tmux display-message -p '#S')

SESSION=${1:-$SESSION}

tmux kill-session
git worktree remove $SESSION

# Initial setup

WORKTREE_FOLDER=${WORKTREE_FOLDER:-.worktrees}
BRANCH=$1

if [ ! -d $WORKTREE_FOLDER ]; then
    mkdir -p $WORKTREE_FOLDER
    echo "/$WORKTREE_FOLDER/" >> .git/info/exclude
    echo 'Created worktree folder'
fi

if ! git show-ref --verify --quiet refs/heads/$BRANCH; then
  echo "Creating branch for $BRANCH"
  git branch $BRANCH
fi


echo "Creating worktree for $BRANCH"
git worktree add $WORKTREE_FOLDER/$BRANCH $BRANCH

cd $WORKTREE_FOLDER/$BRANCH
tmux new -A -s $BRANCH

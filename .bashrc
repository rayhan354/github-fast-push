# DO NOT REPLACE YOUR .bashrc FILE WITH THIS!!! ONLY COPY THE LINES BELOW

git-publish() {
  local root current branch answer

  root=$(git rev-parse --show-toplevel 2>/dev/null) || {
    echo "Error: not inside a Git repository."
    return 1
  }
  cd "$root" || return 1

  current=$(git branch --show-current)
  if [[ -z "$current" ]]; then
    echo "Error: switch to a branch first."
    return 1
  fi

  echo "Local branches:"
  git branch --format='  %(refname:short)'
  read -r -p "Feature branch to commit and push [$current]: " branch
  branch=${branch:-$current}

  if [[ "$branch" == "main" || "$branch" == "master" ]]; then
    echo "Refusing to commit directly to $branch."
    return 1
  fi

  if ! git show-ref --quiet --verify "refs/heads/$branch"; then
    echo "That branch doesn't exist locally."
    return 1
  fi

  if [[ "$branch" != "$current" ]]; then
    echo "Your working changes will be committed on '$branch'."
    read -r -p "Switch to that branch? [y/N] " answer
    [[ "$answer" =~ ^[Yy]$ ]] || return 1
    git switch "$branch" || return 1
  fi

  echo
  echo "Changed files:"
  git status --short
  read -r -p "Stage all changes with 'git add .'? [y/N] " answer
  [[ "$answer" =~ ^[Yy]$ ]] || return 1

  git add . || return 1
  git diff --cached --check || return 1

  if git diff --cached --quiet; then
    echo "No staged changes to commit."
    return 1
  fi

  echo
  echo "Staged summary:"
  git diff --cached --stat

  read -r -p "Commit these changes and push '$branch'? [y/N] " answer
  [[ "$answer" =~ ^[Yy]$ ]] || return 1

  git commit || return 1
  git push -u origin "$branch"
}

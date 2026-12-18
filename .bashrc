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

  # --- Triple-check gate for pushing to main/master ---
  if [[ "$BRANCH" == "main" || "$BRANCH" == "master" ]]; then
    echo
    echo "⚠  You are about to commit and push directly to '$BRANCH'."
    echo "   This bypasses the normal feature-branch workflow."

    # Check 1: acknowledge the branch
    read -r -p "1/3  Are you sure you want to work on '$BRANCH'? [y/N] " c1
    [[ "$c1" =~ ^[Yy]$ ]] || { echo "Aborted."; exit 1; }

    # Check 2: confirm after seeing what will be staged
    echo
    echo "Staged changes:"
    git status --short
    git diff --cached --stat
    read -r -p "2/3  Do these changes look correct for '$BRANCH'? [y/N] " c2
    [[ "$c2" =~ ^[Yy]$ ]] || { echo "Aborted."; exit 1; }

    # Check 3: final confirmation immediately before push
    read -r -p "3/3  FINAL: push this commit to '$BRANCH' now? [y/N] " c3
    [[ "$c3" =~ ^[Yy]$ ]] || { echo "Commit kept locally, not pushed."; exit 1; }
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

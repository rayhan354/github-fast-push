# github-fast-push

A tiny bash function that turns `git add`, `git commit`, and `git push` into a single guided command: **`git-publish`**.

### TL;DR version
Run these commands:
```bash
curl -s https://raw.githubusercontent.com/rayhan354/github-fast-push/main/.bashrc >> ~/.bashrc && source ~/.bashrc
git-publish
```

And you're good to go.

## Overview

This command allows developers to push github repos from anywhere inside any Git repository. It finds the repo root, lets you choose a feature branch, and walks you through staging, committing, and pushing — with confirmation prompts along the way.

## What it does

- Works from any subfolder inside a repo (uses `git rev-parse --show-toplevel`).
- Lists your local branches and defaults to the current one.
- Refuses to commit directly to `main` or `master` as a safety guard.
- Stages all changes with `git add .`, checks the staged diff, then commits and pushes.
- Asks for `y/N` confirmation before each destructive step.

## Requirements

- **Git** (any recent version)
- **Bash** — Linux, macOS, or **Git Bash on Windows**

> **Windows note:** `git-publish` is a Bash function. It will **not** work in PowerShell or CMD. Use **Git Bash** (installed with Git for Windows) or WSL.

## Installation — Linux (and macOS)

Run this **one command** in your terminal:

```bash
curl -s https://raw.githubusercontent.com/rayhan354/github-fast-push/main/.bashrc >> ~/.bashrc && source ~/.bashrc
```

That appends the `git-publish` function to your `~/.bashrc` and reloads it immediately. It applies to every new shell session, so the command is available in **any folder** from now on.

If you'd rather copy-paste manually:

1. Open `~/.bashrc` in an editor.
2. Paste the contents of the repo's `.bashrc` file (the `git-publish() { ... }` block).
3. Run `source ~/.bashrc`.

## Installation — Windows (Git Bash)

Open **Git Bash** and run the exact same one-liner:

```bash
curl -s https://raw.githubusercontent.com/rayhan354/github-fast-push/main/.bashrc >> ~/.bashrc && source ~/.bashrc
```

In Git Bash, `~` maps to `C:\Users\<YourUsername>`, so this adds the function to your user-level Bash profile. If `~/.bashrc` doesn't exist yet, create it first:

```bash
touch ~/.bashrc
```

Then run the `curl` command above.

> **Tip:** If `git-publish` isn't found in a new Git Bash window, make sure your `~/.bashrc` is being sourced. You can force it with `source ~/.bashrc`, or add that line to `~/.bash_profile` if your Git Bash starts as a login shell.

## Usage

Once installed, `cd` into **any** Git repository on your PC and run:

```bash
git-publish
```

The function will:

1. Jump to the repo root.
2. Show your local branches and ask which feature branch to use.
3. Confirm before staging, committing, and pushing.

It adapts automatically to whatever folder you're in — no per-repo configuration is needed.

## Uninstall

Remove the `git-publish` function block from your `~/.bashrc` (or delete the line that defines it), then reload:

```bash
source ~/.bashrc
```

## License

MIT

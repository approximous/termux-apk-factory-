#!/data/data/com.termux/files/usr/bin/bash
set -e

echo "[1/4] Installing git, GitHub CLI (gh), jq, and openssh..."
pkg update -y && pkg install -y git gh jq openssh

echo "[2/4] Setting up ~/projects workspace..."
mkdir -p "$HOME/projects"

echo "[3/4] Configuring Git defaults..."
if [ -z "$(git config --global user.name)" ]; then
  read -p "Enter your Git Name (e.g. Jane Doe): " GIT_NAME
  git config --global user.name "$GIT_NAME"
fi
if [ -z "$(git config --global user.email)" ]; then
  read -p "Enter your GitHub Email: " GIT_EMAIL
  git config --global user.email "$GIT_EMAIL"
fi
git config --global init.defaultBranch main
git config --global credential.helper store

echo "[4/4] Authenticating with GitHub API..."
gh auth login -p https -w
gh auth setup-git

echo "[+] Done! Termux is ready to clone into ~/projects"

# Check GitHub API auth status
gh auth status

# Test cloning a repository
cd ~/projects
gh repo clone owner/repo-name


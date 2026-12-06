#!/usr/bin/env bash
set -e

# 1. Install Homebrew if it isn't already installed
if ! command -v brew >/dev/null 2>&1; then
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  eval "$(/opt/homebrew/bin/brew shellenv)"
fi

# 2. Install all packages and apps from your Brewfile
brew bundle --file="$HOME/.config/Brewfile"

# 3. Whitelist Fish and set it as your default macOS login shell
FISH_PATH="/opt/homebrew/bin/fish"
if ! grep -Fxq "$FISH_PATH" /etc/shells; then
  echo "$FISH_PATH" | sudo tee -a /etc/shells
fi
chsh -s "$FISH_PATH"


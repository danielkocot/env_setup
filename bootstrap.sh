#!/usr/bin/env bash
set -euo pipefail

echo "==============================="
echo "  mac-setup bootstrap"
echo "==============================="

# -------------------------------------------------------------
# 1) Requirements & Environment
# -------------------------------------------------------------

if [[ "$(uname -s)" != "Darwin" ]]; then
  echo "This script only supports macOS."
  exit 1
fi

# Homebrew must already exist because Stage0 guarantees it
if ! command -v brew >/dev/null 2>&1; then
  echo "Homebrew missing. Something went wrong in stage0."
  exit 1
fi

# Load brew env
if [[ -x /opt/homebrew/bin/brew ]]; then
  eval "$(/opt/homebrew/bin/brew shellenv)"
elif [[ -x /usr/local/bin/brew ]]; then
  eval "$(/usr/local/bin/brew shellenv)"
fi

echo "Homebrew ready: $(brew --version | head -1)"

REPO_DIR="$(cd "$(dirname "$0")" && pwd)"


# -------------------------------------------------------------
# 2) Install Brew Packages
# -------------------------------------------------------------

echo ""
echo "==> Installing Brew packages from Brewfile…"
brew bundle --file="$REPO_DIR/Brewfile"


# -------------------------------------------------------------
# 3) Oh My Zsh + Powerlevel10k
# -------------------------------------------------------------

if [[ ! -d "$HOME/.oh-my-zsh" ]]; then
  echo ""
  echo "==> Installing Oh My Zsh (non-interactive)…"
  export RUNZSH="no"
  export KEEP_ZSHRC="yes"
  sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
else
  echo "Oh My Zsh already installed."
fi

echo ""
echo "==> Installing zsh configuration…"
cp "$REPO_DIR/zsh/zshrc" "$HOME/.zshrc"


# -------------------------------------------------------------
# 4) SDKMAN!
# -------------------------------------------------------------

if [[ ! -d "$HOME/.sdkman" ]]; then
  echo ""
  echo "==> Installing SDKMAN…"
  curl -s "https://get.sdkman.io" | bash
else
  echo "SDKMAN already installed."
fi


# -------------------------------------------------------------
# 5) WezTerm Config
# -------------------------------------------------------------

echo ""
echo "==> Installing WezTerm config…"
mkdir -p "$HOME/.config/wezterm"
cp "$REPO_DIR/wezterm/wezterm.lua" "$HOME/.config/wezterm/wezterm.lua"


# -------------------------------------------------------------
# 6) Neovim Config
# -------------------------------------------------------------

if [[ -d "$REPO_DIR/nvim" ]]; then
  echo ""
  echo "==> Installing Neovim configuration…"
  mkdir -p "$HOME/.config"
  rm -rf "$HOME/.config/nvim"
  ln -s "$REPO_DIR/nvim" "$HOME/.config/nvim"
else
  echo ""
  echo "No nvim/ directory found. Skipping Neovim config."
fi


# -------------------------------------------------------------
# 7) fzf post-install
# -------------------------------------------------------------

if command -v fzf >/dev/null 2>&1; then
  echo ""
  echo "==> Installing fzf shell integration…"
  yes | "$(brew --prefix)"/opt/fzf/install --key-bindings --completion --no-bash --no-fish
fi


# -------------------------------------------------------------
# 8) wrap up
# -------------------------------------------------------------

echo ""
echo "==============================="
echo " mac-setup bootstrap complete "
echo "==============================="
echo ""
echo "Next steps:"
echo " 1. Close the terminal"
echo " 2. Open WezTerm"
echo " 3. Run Powerlevel10k wizard (will ask once)"
echo ""
echo "Optional afterwards:"
echo " - Configure SDKMAN (install Java versions etc.)"
echo " - Install Setapp apps via Setapp UI"
echo ""
echo "You can rerun this script safely. It is idempotent."

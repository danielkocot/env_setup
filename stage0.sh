#!/usr/bin/env bash
set -euo pipefail

echo "=== Stage 0: Basic system bootstrap ==="

# 1. Xcode Command Line Tools
if ! xcode-select -p >/dev/null 2>&1; then
  echo "Installing Xcode Command Line Tools…"
  xcode-select --install || true
  echo "Finish the dialog, then rerun this script."
  exit 0
fi

# 2. Homebrew
if ! command -v brew >/dev/null 2>&1; then
  echo "Installing Homebrew…"
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi

# 3. Ensure brew env now exists in this shell
if [[ -x /opt/homebrew/bin/brew ]]; then
  eval "$(/opt/homebrew/bin/brew shellenv)"
elif [[ -x /usr/local/bin/brew ]]; then
  eval "$(/usr/local/bin/brew shellenv)"
fi

# 4. Now we finally can use git
if ! command -v git >/dev/null 2>&1; then
  echo "Git still missing for some reason. Please check Xcode CLT."
  exit 1
fi

# Clone setup repo if not already present
if [[ ! -d "$HOME/env_setup" ]]; then
  git clone https://github.com/danielkocot/env_setup.git "$HOME/env_setup"
fi

cd "$HOME/env_setup"

echo "Handing over to main bootstrap…"
chmod +x bootstrap.sh
./bootstrap.sh

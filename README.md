# Setting a macOS Environment

This repo provisions a Mac with:

- zsh + Oh My Zsh + Powerlevel10k
- Homebrew packages + casks
- SDKMAN! for Java tooling
- WezTerm
- uv for Python ecosystem
- Node via nvm + pnpm
- Productivity tools
- sane defaults

The workflow is **two staged** to handle fresh macOS constraints.

---
 
## 🚀 Day-0 bootstrap (works on a brand-new Mac)
On a fresh macOS installation:

1️⃣ Open Terminal
2️⃣ Run this one command:

```bash
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/danielkocot/env_setup/main/stage0.sh)"
```
Stage-0 will:
- install Xcode Command Line Tools (gives Git + compiler toolchain)
- install Homebrew
- clone this repository into `~/env_setup`
- hand over to the main provisioning script

If Xcode CLT requires UI confirmation, complete it and rerun the above command.

## Phase 2 - Full Setup (automatic)
`stage0.sh` automatically calls:

```
./bootstrap.sh
```

This script:
- installs software via `Brewfile`
- installs Oh My Zsh
- sets Powerlevel10k
- configures SDKMAN!
- configures uv
- applies zsh config
- applies WezTerm config

After it finishes:
1. Close the terminal
2. Open WezTerm
3. The Powerlevel10k wizard will run -> configure prompt once 

## Brewfile
The Brewfile includes:

- core CLI tools
- productivity applications
- GUI tools
- fonts
- platform utilities

You can modify the Brewfile to add/remove tools.

## Setapp & Mac App Store
Setapp is installed but Setapp apps must still be installed via UI. You may optionally use:

```
mas install <id>
```
for App Store apps.

## Directory Layout

```
env_setup/
    stage0.sh               -> runs on a fresh Mac
    bootstrap.sh            -> main provisioning script
    Brewfile                -> installs brew + cask tools
    zsh/zshrc               -> shell configuration
    wezterm/wezterm.lua     -> terminal configuration
```

## Idempotency
Scripts are safe to rerun.\
Detected tools are skipped.\
Nothing destructive happens automatically.

## License
This repository is intended for private or team provisioning.\
Use, fork, adapt freely.
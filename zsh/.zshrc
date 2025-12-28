################################
# Oh My Zsh Core
################################
export ZSH="$HOME/.oh-my-zsh"

ZSH_THEME="powerlevel10k/powerlevel10k"

plugins=(
  git
  fzf
  z
  sdkman
  colored-man-pages
  command-not-found
)

source "$ZSH/oh-my-zsh.sh"


################################
# General Shell Behaviour
################################
export EDITOR="nvim"
export VISUAL="$EDITOR"

setopt autocd
setopt hist_ignore_all_dups
setopt share_history
setopt correct


################################
# Homebrew
################################
if [[ -x /opt/homebrew/bin/brew ]]; then
  eval "$(/opt/homebrew/bin/brew shellenv)"
elif [[ -x /usr/local/bin/brew ]]; then
  eval "$(/usr/local/bin/brew shellenv)"
fi


################################
# Core CLI Paths
################################
export PATH="$HOMEBREW_PREFIX/opt/coreutils/libexec/gnubin:$PATH"
export PATH="$HOMEBREW_PREFIX/bin:$HOMEBREW_PREFIX/sbin:$PATH"


################################
# SDKMAN!
################################
if [ -s "$HOME/.sdkman/bin/sdkman-init.sh" ]; then
  export SDKMAN_DIR="$HOME/.sdkman"
  source "$HOME/.sdkman/bin/sdkman-init.sh"
fi


################################
# Node (nvm)
################################
export NVM_DIR="$HOME/.nvm"
[ -s "$HOMEBREW_PREFIX/opt/nvm/nvm.sh" ] && source "$HOMEBREW_PREFIX/opt/nvm/nvm.sh"


################################
# pnpm
################################
export PNPM_HOME="$HOME/.pnpm"
case ":$PATH:" in
  *":$PNPM_HOME:"*) ;;
  *) export PATH="$PNPM_HOME:$PATH" ;;
esac


################################
# uv – Python toolchain and tools
################################
if command -v uv >/dev/null 2>&1; then
  # Autocomplete for uv
  eval "$(uv generate-shell-completion zsh 2>/dev/null)" || true
  # Prefer sane Python handling
  export UV_PYTHON_PREFERENCE=system
fi


################################
# fzf Integration
################################
if [ -f "$HOMEBREW_PREFIX/opt/fzf/shell/key-bindings.zsh" ]; then
  source "$HOMEBREW_PREFIX/opt/fzf/shell/key-bindings.zsh"
fi
if [ -f "$HOMEBREW_PREFIX/opt/fzf/shell/completion.zsh" ]; then
  source "$HOMEBREW_PREFIX/opt/fzf/shell/completion.zsh"
fi


################################
# z integration (directory jumper)
################################
if [ -f "$HOMEBREW_PREFIX/etc/profile.d/z.sh" ]; then
  . "$HOMEBREW_PREFIX/etc/profile.d/z.sh"
fi


################################
# Aliases
################################
alias ll='eza -lh --git'
alias la='eza -lha --git'
alias v='nvim'
alias cat='bat'
alias json='jq'
alias y='yq'
alias ..='cd ..'
alias ...='cd ../..'
alias gs='git status'

# Encourage using uv instead of pip directly
alias pip='echo "Use uv instead of pip" && false'
alias py='uv run python'
alias pyr='uv run'


################################
# Powerlevel10k
################################
[[ -f "$HOME/.p10k.zsh" ]] && source "$HOME/.p10k.zsh"

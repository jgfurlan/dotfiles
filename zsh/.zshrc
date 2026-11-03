# ~/.zshrc — jgfurlan (macOS + Linux)
# Segredos NUNCA aqui: ficam em ~/.secrets (fora do git), carregado abaixo.

export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="robbyrussell"
plugins=(git zsh-syntax-highlighting zsh-autosuggestions)

# Homebrew (macOS)
[[ -x /opt/homebrew/bin/brew ]] && eval "$(/opt/homebrew/bin/brew shellenv)"

source $ZSH/oh-my-zsh.sh

# Auto-start tmux (exceto no Warp e em SSH)
if command -v tmux &>/dev/null && [ -z "$TMUX" ] && [ -z "$SSH_CONNECTION" ] && [ "$TERM_PROGRAM" != "WarpTerminal" ]; then
  tmux new -A -s default
fi

# Editor
export EDITOR=nvim
export VISUAL=nvim
export GIT_EDITOR=nvim
alias vim="nvim"
alias zshcfg="vim ~/.zshrc"

# Git
alias gcm="git checkout master"
alias gcount='git rev-list --count HEAD'

mcd () { mkdir -p "$1"; cd "$1"; }

# PATH
path=("$HOME/.local/bin" "$HOME/.cargo/bin" "$HOME/.opencode/bin" "$HOME/.juliaup/bin" $path)
export PATH

# Python (pyenv)
export PYENV_ROOT="$HOME/.pyenv"
command -v pyenv >/dev/null || path+=("$PYENV_ROOT/bin")
command -v pyenv >/dev/null && eval "$(pyenv init -)"

# Java (sdkman)
export SDKMAN_DIR="$HOME/.sdkman"
[[ -s "$SDKMAN_DIR/bin/sdkman-init.sh" ]] && source "$SDKMAN_DIR/bin/sdkman-init.sh"

# Deno
[[ -f "$HOME/.deno/env" ]] && . "$HOME/.deno/env"

# Julia
[[ -f "$HOME/.julia/juliaup/completions/zsh.zsh" ]] && source "$HOME/.julia/juliaup/completions/zsh.zsh"

export NVIM_TEST=1

# Específico de WSL (ignorado no Mac)
if grep -qi microsoft /proc/version 2>/dev/null; then
  export BROWSER="$HOME/.local/bin/wslview"
  export LD_LIBRARY_PATH=/usr/lib/wsl/lib:$LD_LIBRARY_PATH
  export MESA_LOADER_DRIVER_OVERRIDE=d3d12
  export GALLIUM_DRIVER=d3d12
fi

# Segredos e ajustes locais (fora do git)
[[ -f "$HOME/.secrets" ]] && source "$HOME/.secrets"
[[ -f "$HOME/.zshrc.local" ]] && source "$HOME/.zshrc.local"

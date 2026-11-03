#!/usr/bin/env bash
# Setup do Mac a partir deste repo:  git clone https://github.com/jgfurlan/dotfiles ~/dotfiles && ~/dotfiles/install.sh
set -euo pipefail
DOT="$(cd "$(dirname "$0")" && pwd)"

link() { mkdir -p "$(dirname "$2")"; [ -e "$2" ] && [ ! -L "$2" ] && mv "$2" "$2.bak"; ln -sfn "$1" "$2"; echo "link $2"; }

# 1. Homebrew + pacotes
if ! command -v brew >/dev/null; then
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  eval "$(/opt/homebrew/bin/brew shellenv)"
fi
brew bundle --file="$DOT/Brewfile" || echo "!! alguns itens do Brewfile falharam, veja acima"

# 2. oh-my-zsh + plugins
[ -d ~/.oh-my-zsh ] || RUNZSH=no KEEP_ZSHRC=yes sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
C=${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/plugins
[ -d $C/zsh-autosuggestions ]     || git clone -q https://github.com/zsh-users/zsh-autosuggestions $C/zsh-autosuggestions
[ -d $C/zsh-syntax-highlighting ] || git clone -q https://github.com/zsh-users/zsh-syntax-highlighting $C/zsh-syntax-highlighting

# 3. Dotfiles (symlinks)
link "$DOT/zsh/.zshrc"            ~/.zshrc
link "$DOT/git/.gitconfig"        ~/.gitconfig
link "$DOT/tmux/.tmux.conf"       ~/.tmux.conf
link "$DOT/gh/config.yml"         ~/.config/gh/config.yml
link "$DOT/claude/settings.json"  ~/.claude/settings.json
link "$DOT/claude/keybindings.json" ~/.claude/keybindings.json
mkdir -p ~/.pi/agent
for d in skills extensions; do link "$DOT/pi/agent/$d" ~/.pi/agent/$d; done
# Configs do Pi com chaves: copia o modelo uma vez, você preenche localmente
for f in settings.json models.json; do [ -f ~/.pi/agent/$f ] || cp "$DOT/pi/agent/$f.example" ~/.pi/agent/$f; done

# 4. Neovim (repo próprio)
[ -d ~/.config/nvim ] || git clone -q https://github.com/jgfurlan/neovimrc ~/.config/nvim

# 5. Toolchains fora do brew
[ -d ~/.sdkman ] || curl -s "https://get.sdkman.io?rcupdate=false" | bash
command -v rustc >/dev/null || rustup-init -y --no-modify-path
npm i -g $(grep -v '^#' "$DOT/packages/npm-global.txt" | tr '\n' ' ') || true

# 6. Segredos
if [ ! -f ~/.secrets ]; then cp "$DOT/secrets.example" ~/.secrets; chmod 600 ~/.secrets; echo ">> preencha ~/.secrets e ~/.pi/agent/{settings,models}.json"; fi
echo ">> pronto. Rode: gh auth login && exec zsh"

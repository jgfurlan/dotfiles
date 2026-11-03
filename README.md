# dotfiles

Configuração pessoal (zsh, git, tmux, gh, Claude Code, Pi agent) + setup do Mac.

```bash
git clone https://github.com/jgfurlan/dotfiles ~/dotfiles && ~/dotfiles/install.sh
```

| Pasta | Conteúdo |
|---|---|
| `zsh/` `git/` `tmux/` `gh/` | dotfiles, linkados em `~` pelo `install.sh` |
| `claude/` | `settings.json` e `keybindings.json` do Claude Code |
| `pi/agent/` | skills, extensions e **modelos** de config (`*.example`, sem chaves) |
| `Brewfile` | pacotes do Homebrew (traduzido do antigo Fedora/WSL) |
| `packages/` | inventário do Fedora: dnf, npm global, `~/.local/bin` |
| `legacy-wsl/` | setup antigo do WSL2 Fedora 44 |

Neovim fica em [jgfurlan/neovimrc](https://github.com/jgfurlan/neovimrc).

**Segredos nunca entram aqui**: vão em `~/.secrets` (modelo em `secrets.example`), `~/.gitconfig.local` e `~/.zshrc.local`.

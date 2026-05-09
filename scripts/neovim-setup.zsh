#!/bin/zsh
# Categoria: Neovim Setup

echo "Instalando Neovim (versão manual)..."

# Supondo que você baixou na pasta ~/downloads/nvim
NVIM_PATH="$HOME/downloads/nvim"

if [ -d "$NVIM_PATH" ]; then
    sudo cp -r $NVIM_PATH/bin/* /usr/local/bin/
    sudo cp -r $NVIM_PATH/lib/* /usr/local/lib/
    sudo cp -r $NVIM_PATH/share/* /usr/local/share/
    echo "Neovim instalado em /usr/local/"
else
    echo "Erro: Pasta do Neovim não encontrada em $NVIM_PATH"
fi

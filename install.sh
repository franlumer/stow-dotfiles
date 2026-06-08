#!/usr/bin/env bash
set -e

echo "[+] Instalando dependencias"
sudo apt update
sudo apt install -y zsh curl ca-certificates fonts-powerline eza stow bat micro

# Backup de .zshrc existente (por si ya hay uno real, no symlink)
if [ -f "$HOME/.zshrc" ] && [ ! -L "$HOME/.zshrc" ]; then
    echo "[!] Haciendo backup de .zshrc existente"
    cp "$HOME/.zshrc" "$HOME/.zshrc.backup.$(date +%Y%m%d_%H%M%S)"
fi

# Oh My Zsh en la ubicación personalizada
ZSH="$HOME/.zsh_config/modules/oh-my-zsh"
ZSH_CUSTOM="$ZSH/custom"
export ZSH ZSH_CUSTOM RUNZSH=no CHSH=no

echo "[+] Instalando Oh My Zsh"
if [ ! -d "$ZSH" ]; then
    sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
    # OMZ instala en ~/.oh-my-zsh por defecto, lo movemos
    [ -d "$HOME/.oh-my-zsh" ] && mv "$HOME/.oh-my-zsh" "$ZSH"
    [ -f "$HOME/.zshrc" ] && rm "$HOME/.zshrc"
fi

echo "[+] Instalando Powerlevel10k"
[ ! -d "$ZSH_CUSTOM/themes/powerlevel10k" ] && \
    git clone --depth=1 https://github.com/romkatv/powerlevel10k.git "$ZSH_CUSTOM/themes/powerlevel10k"

echo "[+] Instalando plugins"
[ ! -d "$ZSH_CUSTOM/plugins/zsh-autosuggestions" ] && \
    git clone https://github.com/zsh-users/zsh-autosuggestions "$ZSH_CUSTOM/plugins/zsh-autosuggestions"
[ ! -d "$ZSH_CUSTOM/plugins/zsh-syntax-highlighting" ] && \
    git clone https://github.com/zsh-users/zsh-syntax-highlighting "$ZSH_CUSTOM/plugins/zsh-syntax-highlighting"

echo "[+] Aplicando dotfiles con Stow"
cd "$(dirname "$0")"   # asegura que stow corra desde la raíz del repo
stow zsh ghostty micro

echo "[+] Cambiando shell por defecto a zsh"
chsh -s "$(which zsh)"

echo "[+] Instalación completa"
echo "[!] Cerrá y volvé a abrir la terminal para aplicar los cambios"

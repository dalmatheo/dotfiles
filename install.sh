#!/bin/bash
set -e

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

git submodule update --init --recursive

sudo pacman -S --needed --noconfirm git base-devel stow

mkdir -p "$HOME/.config" "$HOME/.ssh" "$HOME/.local/share" "$HOME/Pictures"

stow -d "$DOTFILES_DIR" -t "$HOME" .

echo "Installing packages..."

if [ -f "$DOTFILES_DIR/packages.txt" ]; then
    grep -vE '^\s*#|^\s*$' "$DOTFILES_DIR/packages.txt" | sudo pacman -S --needed --noconfirm -
else
    echo "Warning: packages.txt not found."
fi

HYPR_VER=$(pacman -Q hyprland 2>/dev/null | grep -oE '[0-9]+\.[0-9]+')

if [ -n "$HYPR_VER" ]; then
    PLUGIN_DIR="$HOME/.config/hypr/plugins/split-monitor-workspaces"
    mkdir -p "$HOME/.config/hypr/plugins"

    if [ ! -d "$PLUGIN_DIR" ]; then
        git clone https://github.com/zjeffer/split-monitor-workspaces "$PLUGIN_DIR"
    fi

    git -C "$PLUGIN_DIR" fetch -Ppft
    git -C "$PLUGIN_DIR" checkout "release/${HYPR_VER}.x"
else
    echo "Warning: hyprland is not installed. Skipping plugin setup."
fi

if ! command -v paru &> /dev/null; then
    echo "Paru is not installed. Installing now..."
    TEMP_DIR=$(mktemp -d)
    git clone https://aur.archlinux.org/paru.git "$TEMP_DIR/paru"
    (cd "$TEMP_DIR/paru" && makepkg -si --noconfirm)
    rm -rf "$TEMP_DIR"
else
    echo "Paru is already installed."
fi

echo "Installing AUR packages..."

if [ -f "$DOTFILES_DIR/aur.txt" ]; then
    grep -vE '^\s*#|^\s*$' "$DOTFILES_DIR/aur.txt" | paru -S --needed --noconfirm -
else
    echo "Warning: aur.txt not found."
fi

if [ ! -d "$HOME/.oh-my-zsh" ]; then
    echo "Installing Oh My Zsh..."
    KEEP_ZSHRC=yes sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended
fi

sudo systemctl enable bluetooth.service
sudo systemctl enable procon2-driver.service
sudo systemctl enable greetd

sudo cp /usr/share/hyprlogin/greetd-config.toml /etc/greetd/config.toml


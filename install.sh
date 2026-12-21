#!/usr/bin/env bash
# Установка дотфайлов (i3dots) через симлинки с бэкапом существующих конфигов.
# Usage: ./install.sh [--dry-run] [--deps]
set -euo pipefail

DOTFILES="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BACKUP="$HOME/.dotfiles-backup-$(date +%Y%m%d-%H%M%S)"
DRY=0
DEPS=0

for arg in "$@"; do
    case "$arg" in
        --dry-run) DRY=1 ;;
        --deps)    DEPS=1 ;;
        -h|--help)
            echo "Usage: $0 [--dry-run] [--deps]"
            echo "  --dry-run  показать действия, ничего не менять"
            echo "  --deps     установить зависимости (pacman/yay)"
            exit 0 ;;
        *) echo "Неизвестный аргумент: $arg" >&2; exit 1 ;;
    esac
done

if (( DEPS )); then
    if ! command -v pacman >/dev/null 2>&1; then
        echo "pacman не найден, пропускаю --deps"
    else
        PKGS=(
            i3-wm polybar picom kitty rofi dunst btop fastfetch cava eww
            feh xorg-xrandr xorg-xsetroot xorg-xrdb
            pipewire pipewire-pulse wireplumber
            zsh neovim git curl unzip
            ttf-nerd-fonts-symbols ttf-font-awesome noto-fonts
        )
        if (( EUID == 0 )); then SUDO=""; else SUDO="sudo"; fi
        $SUDO pacman -S --needed --noconfirm "${PKGS[@]}"
    fi
fi

link() {
    local src="$1" dst="$2"
    local rel="${dst#$HOME/}"

    if [[ -L "$dst" && "$(readlink "$dst")" == "$src" ]]; then
        echo "уже установлено: ~/$rel"
        return
    fi

    if (( DRY )); then
        [[ -e "$dst" || -L "$dst" ]] && echo "было бы забэкаплено: ~/$rel"
        echo "было бы слинковано: ~/$rel -> $src"
        return
    fi

    if [[ -e "$dst" || -L "$dst" ]]; then
        mkdir -p "$BACKUP/$(dirname "$rel")"
        mv "$dst" "$BACKUP/$rel"
    fi

    mkdir -p "$(dirname "$dst")"
    ln -s "$src" "$dst"
    echo "слинковано: ~/$rel -> $src"
}

# --- Конфиги в ~/.config ---
for d in "$DOTFILES"/.config/*; do
    [[ -e "$d" ]] || continue
    link "$d" "$HOME/.config/$(basename "$d")"
done

# --- Файлы в домашней директории ---
for f in "$DOTFILES"/.zshrc "$DOTFILES"/.zshenv "$DOTFILES"/.profile "$DOTFILES"/.bashrc \
         "$DOTFILES"/.xinitrc "$DOTFILES"/.Xresources "$DOTFILES"/.p10k.zsh \
         "$DOTFILES"/.gtkrc-2.0 "$DOTFILES"/.fehbg; do
    [[ -e "$f" ]] || continue
    link "$f" "$HOME/$(basename "$f")"
done

# --- Скрипты в ~/.local/bin ---
mkdir -p "$HOME/.local/bin"
for f in "$DOTFILES"/.local/bin/*; do
    [[ -e "$f" ]] || continue
    chmod +x "$f"
    link "$f" "$HOME/.local/bin/$(basename "$f")"
done

# --- Обои ---
mkdir -p "$HOME/wallpapers"
for f in "$DOTFILES"/wallpapers/*; do
    [[ -e "$f" ]] || continue
    dst="$HOME/wallpapers/$(basename "$f")"
    if [[ -e "$dst" ]]; then
        echo "обои уже есть: ~/wallpapers/$(basename "$f")"
    elif (( DRY )); then
        echo "было бы слинковано: ~/wallpapers/$(basename "$f")"
    else
        ln -s "$f" "$dst"
        echo "слинковано: ~/wallpapers/$(basename "$f")"
    fi
done

# --- Права на исполняемые скрипты в конфигах ---
if (( ! DRY )); then
    find "$DOTFILES/.config" -type f -name '*.sh' -exec chmod +x {} \;
fi

if (( DRY )); then
    echo "Dry-run завершён."
else
    if [[ -d "$BACKUP" ]]; then
        echo "Бэкап старых конфигов: $BACKUP"
    fi
    echo "Готово! Перезайдите в сессию (или перезапустите i3) для применения."
fi

#!/usr/bin/env bash
set -euo pipefail

DOTFILES="$(cd "$(dirname "$0")" && pwd)"
DRY_RUN=false

# Kolorki
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

log()  { echo -e "${GREEN}[OK]${NC} $1"; }
warn() { echo -e "${YELLOW}[SKIP]${NC} $1"; }
err()  { echo -e "${RED}[ERR]${NC} $1"; }

# Symlink katalogu: $1=source_dir, $2=target_dir
link_dir() {
    local src="$1" dst="$2"
    if [ -L "$dst" ]; then
        local current=$(readlink "$dst")
        if [ "$current" = "$src" ]; then
            warn "$dst -> już wskazuje na $src"
            return
        fi
        warn "$dst -> istnieje inny symlink ($current), pomijam"
        return
    fi
    if [ -d "$dst" ]; then
        # Backup istniejącego katalogu
        local bak="${dst}.bak.$(date +%s)"
        mv "$dst" "$bak"
        warn "Backup $dst -> $bak"
    fi
    [ "$DRY_RUN" = true ] && { log "[dry] ln -s $src $dst"; return; }
    ln -s "$src" "$dst"
    log "$dst -> $src"
}

# Symlink pliku: $1=source_file, $2=target_file
link_file() {
    local src="$1" dst="$2"
    local dst_dir=$(dirname "$dst")
    mkdir -p "$dst_dir"

    if [ -L "$dst" ]; then
        local current=$(readlink "$dst")
        if [ "$current" = "$src" ]; then
            warn "$dst -> już wskazuje na $src"
            return
        fi
        warn "$dst -> istnieje inny symlink ($current), pomijam"
        return
    fi
    if [ -f "$dst" ]; then
        local bak="${dst}.bak.$(date +%s)"
        mv "$dst" "$bak"
        warn "Backup $dst -> $bak"
    fi
    [ "$DRY_RUN" = true ] && { log "[dry] ln -s $src $dst"; return; }
    ln -s "$src" "$dst"
    log "$dst -> $src"
}

install() {
    echo "==> Instalacja dotfiles z: $DOTFILES"
    echo

    # --dry-run
    if [ "${1:-}" = "--dry-run" ]; then
        DRY_RUN=true
        echo -e "${YELLOW}[DRY RUN]${NC} - nic nie zostanie zmienione"
        echo
    fi

    # === Katalogi ~/.config/<app>/ ===
    local config_dirs=(
        nvim alacritty tmux hypr waybar
        mako fastfetch btop walker
    )
    for dir in "${config_dirs[@]}"; do
        local src="$DOTFILES/config/$dir"
        local dst="$HOME/.config/$dir"
        if [ -d "$src" ]; then
            link_dir "$src" "$dst"
        else
            warn "Brak źródła: $src (pomijam)"
        fi
    done

    # === Pojedyncze pliki w ~/.config/ ===
    # starship.toml
    link_file "$DOTFILES/config/starship/starship.toml" "$HOME/.config/starship.toml"

    # === Pliki w ~/ ===
    local home_files=(.zshrc .tmux.conf)
    for f in "${home_files[@]}"; do
        link_file "$DOTFILES/home/$f" "$HOME/$f"
    done

    echo
    echo "==> Gotowe! Zrestartuj terminal lub przeładuj:"
    echo "    source ~/.zshrc"
    echo "    tmux source-file ~/.tmux.conf"
}

uninstall() {
    echo "==> Usuwanie symlinków..."
    local targets=(
        "$HOME/.config/nvim"
        "$HOME/.config/alacritty"
        "$HOME/.config/tmux"
        "$HOME/.config/hypr"
        "$HOME/.config/waybar"
        "$HOME/.config/mako"
        "$HOME/.config/fastfetch"
        "$HOME/.config/btop"
        "$HOME/.config/walker"
        "$HOME/.config/starship.toml"
        "$HOME/.zshrc"
        "$HOME/.tmux.conf"
    )
    for t in "${targets[@]}"; do
        if [ -L "$t" ]; then
            rm "$t"
            log "Usunięto symlink: $t"
        elif [ -e "$t" ]; then
            warn "$t istnieje (nie jest symlinkiem), nie usuwam"
        fi
    done
    echo "==> Odinstalowane."
}

case "${1:-}" in
    --dry-run) install --dry-run ;;
    --uninstall) uninstall ;;
    *) install "$@" ;;
esac

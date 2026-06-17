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
    [ ! -d "$src" ] && { warn "Brak źródła: $src (pomijam)"; return; }
    if [ -L "$dst" ]; then
        local current; current=$(readlink "$dst")
        if [ "$current" = "$src" ]; then
            warn "$dst -> już OK"
            return
        fi
        warn "$dst -> inny symlink ($current), pomijam"
        return
    fi
    if [ -d "$dst" ]; then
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
    [ ! -f "$src" ] && { warn "Brak źródła: $src (pomijam)"; return; }
    mkdir -p "$(dirname "$dst")"

    if [ -L "$dst" ]; then
        local current; current=$(readlink "$dst")
        if [ "$current" = "$src" ]; then
            warn "$dst -> już OK"
            return
        fi
        warn "$dst -> inny symlink ($current), pomijam"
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
    echo "==> Dotfiles: $DOTFILES"
    echo

    if [ "${1:-}" = "--dry-run" ]; then
        DRY_RUN=true
        echo -e "${YELLOW}[DRY RUN]${NC} - podgląd"
        echo
    fi

    local selected=()
    for arg in "$@"; do
        [[ "$arg" != --* ]] && selected+=("$arg")
    done

    # Jeśli nie podano filtrów, instaluj wszystko
    if [ ${#selected[@]} -eq 0 ]; then
        selected=(all)
    fi

    contains() {
        local e match="$1"; shift
        for e; do [[ "$e" == "all" || "$e" == "$match" ]] && return 0; done
        return 1
    }

    # === nvim ===
    if contains nvim "${selected[@]}"; then
        echo "--- nvim ---"
        link_dir "$DOTFILES/config/nvim" "$HOME/.config/nvim"
    fi

    # === tmux ===
    if contains tmux "${selected[@]}"; then
        echo "--- tmux ---"
        link_dir "$DOTFILES/config/tmux" "$HOME/.config/tmux"
        link_file "$DOTFILES/home/.tmux.conf" "$HOME/.tmux.conf"
    fi

    # === alacritty ===
    if contains alacritty "${selected[@]}"; then
        echo "--- alacritty ---"
        link_dir "$DOTFILES/config/alacritty" "$HOME/.config/alacritty"
    fi

    # === zsh ===
    if contains zsh "${selected[@]}"; then
        echo "--- zsh ---"
        link_file "$DOTFILES/home/.zshrc" "$HOME/.zshrc"
    fi

    # === starship ===
    if contains starship "${selected[@]}"; then
        echo "--- starship ---"
        link_file "$DOTFILES/config/starship/starship.toml" "$HOME/.config/starship.toml"
    fi

    # === hypr/waybar/mako (tylko Hyprland) ===
    if contains hypr "${selected[@]}"; then
        echo "--- hypr ---"
        link_dir "$DOTFILES/config/hypr" "$HOME/.config/hypr"
        link_dir "$DOTFILES/config/waybar" "$HOME/.config/waybar"
        link_dir "$DOTFILES/config/mako" "$HOME/.config/mako"
    fi

    # === extras (fastfetch, btop, walker) ===
    if contains extras "${selected[@]}"; then
        echo "--- extras ---"
        link_dir "$DOTFILES/config/fastfetch" "$HOME/.config/fastfetch"
        link_dir "$DOTFILES/config/btop" "$HOME/.config/btop"
        link_dir "$DOTFILES/config/walker" "$HOME/.config/walker"
    fi

    echo
    echo "==> Gotowe!"
}

uninstall() {
    local targets=(
        "$HOME/.config/nvim"
        "$HOME/.config/tmux"
        "$HOME/.tmux.conf"
        "$HOME/.config/alacritty"
        "$HOME/.zshrc"
        "$HOME/.config/starship.toml"
        "$HOME/.config/hypr"
        "$HOME/.config/waybar"
        "$HOME/.config/mako"
        "$HOME/.config/fastfetch"
        "$HOME/.config/btop"
        "$HOME/.config/walker"
    )
    for t in "${targets[@]}"; do
        if [ -L "$t" ]; then
            rm "$t"
            log "Usunięto symlink: $t"
        elif [ -e "$t" ]; then
            warn "$t istnieje (nie jest symlinkiem), pomijam"
        fi
    done
    echo "==> Odinstalowane."
}

usage() {
    echo "Użycie: ./install.sh [opcje] [komponenty...]"
    echo ""
    echo "Komponenty:"
    echo "  nvim       Neovim (LazyVim)"
    echo "  tmux       Tmux + .tmux.conf"
    echo "  alacritty  Terminal Alacritty"
    echo "  zsh        Shell .zshrc"
    echo "  starship   Prompt Starship"
    echo "  hypr       Hyprland + waybar + mako"
    echo "  extras     Fastfetch + btop + walker"
    echo "  all        Wszystko (domyślnie)"
    echo ""
    echo "Opcje:"
    echo "  --dry-run  Podgląd bez zmian"
    echo "  --uninstall Usuń wszystkie symlinki"
    echo ""
    echo "Przykład (42 Warszawa):"
    echo "  ./install.sh nvim tmux zsh starship"
}

case "${1:-}" in
    --help|-h) usage ;;
    --uninstall) uninstall ;;
    *) install "$@" ;;
esac

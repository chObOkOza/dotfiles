# dotfiles

Konfiguracje dla Arch Linux + Hyprland. Działa na każdym Linuksie — zero sudo.

## Nowy komputer — szybki start

```bash
# 1. Sklonuj repo
git clone git@github.com:chObOkOza/dotfiles.git ~/dotfiles
cd ~/dotfiles

# 2. Zainstaluj symlinki (wybierz co potrzebujesz)
./install.sh               # wszystko
./install.sh nvim tmux zsh starship   # minimum na 42

# 3. Zainstaluj binarki (każda bez sudo)
# Neovim
wget https://github.com/neovim/neovim/releases/latest/download/nvim.appimage \
  -O ~/.local/bin/nvim && chmod +x ~/.local/bin/nvim

# Tmux + tpm
brew install tmux 2>/dev/null || apt install tmux 2>/dev/null
git clone https://github.com/tmux-plugins/tpm ~/.config/tmux/plugins/tpm

# Starship
curl -sS https://starship.rs/install.sh | sh -s -- -b ~/.local/bin
```

Po uruchomieniu nvim: LazyVim sam doinstaluje pluginy  
W tmux: `prefix + I` zainstaluje pluginy (resurrect, continuum)

## Zawartość

| Komponent | Pliki | Opis |
|-----------|-------|------|
| `nvim` | `config/nvim/` | Neovim (LazyVim) |
| `tmux` | `config/tmux/`, `home/.tmux.conf` | Multiplexer + pluginy (tpm) |
| `alacritty` | `config/alacritty/` | Terminal GPU |
| `zsh` | `home/.zshrc` | Shell |
| `starship` | `config/starship/` | Prompt |
| `hypr` | `config/hypr/`, `waybar/`, `mako/` | Hyprland + bar + powiadomienia |
| `extras` | `config/fastfetch/`, `btop/`, `walker/` | System info, monitor, launcher |

## Instalacja

```bash
git clone git@github.com:chObOkOza/dotfiles.git ~/dotfiles
cd ~/dotfiles
chmod +x install.sh

# Wszystko (na swoim komputerze)
./install.sh

# Tylko wybrane (np. w 42 Warszawa)
./install.sh nvim tmux zsh starship

# Z alacritty (jeśli jest zainstalowany)
./install.sh nvim tmux alacritty zsh starship

# Podgląd bez zmian
./install.sh --dry-run nvim tmux

# Usuwanie symlinków
./install.sh --uninstall
```

## 42 Warszawa — bez sudo

W 42 nie masz sudo, ale dotfiles działają bez niego (same symlinki). Potrzebujesz tylko binarek:

### Neovim
```bash
# AppImage (najprościej)
wget https://github.com/neovim/neovim/releases/latest/download/nvim.appimage
chmod +x nvim.appimage
mv nvim.appimage ~/.local/bin/nvim

# Albo homebrew (jeśli jest w 42)
brew install neovim
```

### Tmux
```bash
# Homebrew
brew install tmux

# Tmux Plugin Manager (potem w nvim/tmux)
git clone https://github.com/tmux-plugins/tpm ~/.config/tmux/plugins/tpm
# W tmux: prefix + I (instaluje pluginy)
```

### Starship
```bash
curl -sS https://starship.rs/install.sh | sh -s -- -b ~/.local/bin
```

### Alacritty (opcjonalnie)
W 42 może nie działać bez GPU/OpenGL. Alternatywy:
- `kitty` — też GPU, podobna konfiguracja
- Terminal systemowy — zawsze działa

## Zależności

- **omarchy** — motywy w repo są skopiowane bezpośrednio, nie wymagają omarchy
- **tpm** — pluginy tmux (resurrect, continuum) instaluje się przez tpm

## Bezpieczeństwo

API keys i sekrety trzymaj poza repo. `.bashrc` **nie jest** w dotfiles (są w nim `OPENROUTER_API_KEY` i `DEEPSEEK_API_KEY`).

Jak chcesz trzymać sekrety razem z dotfiles ale bezpiecznie:
```bash
# ~/.secrets (NIE w repo, dodaj do .gitignore)
export OPENROUTER_API_KEY='sk-or-v1-...'
export DEEPSEEK_API_KEY='sk-...'

# W ~/.zshrc lub ~/.bashrc:
source ~/.secrets
```

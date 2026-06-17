# dotfiles

Moje dotfiles dla Arch Linux + Hyprland.

## Zawartość

| Config | Opis |
|--------|------|
| `alacritty` | Terminal GPU |
| `btop` | Monitor zasobów |
| `fastfetch` | System info |
| `hypr` | Hyprland WM (bindings, apps, wygląd) |
| `mako` | Powiadomienia |
| `nvim` | Neovim (LazyVim) |
| `starship` | Prompt |
| `tmux` | Multiplexer |
| `waybar` | Status bar |
| `zsh` | Shell config |

## Instalacja

```bash
git clone git@github.com:chObOkOza/dotfiles.git ~/dotfiles
cd ~/dotfiles
./install.sh          # instaluje symlinki
./install.sh --dry-run  # podgląd bez zmian
./install.sh --uninstall # usuwa symlinki
```

## Zależności

- **omarchy** — motywy kolorystyczne (pliki theme.lua, mako.ini, btop.theme pochodzą z omarchy)
- **tpm** — tmux plugin manager (`~/.config/tmux/plugins/tpm`)
- Tmux pluginy (`tpm`, `tmux-resurrect`, `tmux-continuum`) są zarządzane przez tpm i **nie** są w repo

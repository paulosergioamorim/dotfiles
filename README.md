# dotfiles

My Arch Linux + [Sway](https://swaywm.org) setup, managed with [GNU Stow](https://www.gnu.org/software/stow/).

## Packages

Each top-level folder is a Stow package that mirrors the layout of `$HOME`.

| Package | Links to | Description |
| --- | --- | --- |
| `backgrounds` | `~/backgrounds` | Wallpapers |
| `clang-format` | `~/.clang-format` | C/C++ style: 4 spaces, 120 columns |
| `discord` | `~/.config/discord/settings.json` | Skips host updates; copied once by `make`, not linked |
| `ghci` | `~/.ghci` | Uses Neovim as the editor |
| `kitty` | `~/.config/kitty` | Terminal |
| `sway` | `~/.config/sway` | Window manager |
| `tmux` | `~/.tmux.conf` | `Ctrl+Space` prefix, vi mode, persistent sessions |
| `vim` | `~/.vimrc` | Minimal Vim config |
| `waybar` | `~/.config/waybar` | Status bar; `launch.sh` uses `desktop.jsonc` on machines without a battery |
| `wofi` | `~/.config/wofi` | Launcher |
| `zsh` | `~/.zshrc`, `~/.zprofile` | Shell; starts Sway on tty1 login |

### Neovim

The Neovim config lives in its own repository, a fork of kickstart.nvim:
[paulosergioamorim/kickstart.nvim](https://github.com/paulosergioamorim/kickstart.nvim/tree/paulosergio)
(branch `paulosergio`).

## Installation

Install the dependencies:

```sh
sudo pacman -S --needed git make stow \
    sway swayidle swaylock waybar wofi kitty mako kwallet polkit-kde-agent \
    grim slurp wl-clipboard brightnessctl libpulse wireplumber playerctl pavucontrol btop \
    zsh tmux vim neovim fzf zoxide yazi go \
    ttf-jetbrains-mono-nerd
```

Optional: `clang` (clang-format), `ghc` (GHCi), `discord` and `pnpm`.

Clone into `$HOME` (Stow links into the parent directory) and run `make`, which links every package
and copies the Discord settings if they do not exist yet:

```sh
git clone https://github.com/paulosergioamorim/dotfiles.git ~/dotfiles
cd ~/dotfiles
make
```

Then get the Neovim config:

```sh
git clone -b paulosergio https://github.com/paulosergioamorim/kickstart.nvim.git ~/.config/nvim
```

And the tmux plugins that save and restore sessions
([tmux-resurrect](https://github.com/tmux-plugins/tmux-resurrect) and
[tmux-continuum](https://github.com/tmux-plugins/tmux-continuum)):

```sh
git clone https://github.com/tmux-plugins/tmux-resurrect.git ~/.tmux/plugins/tmux-resurrect
git clone https://github.com/tmux-plugins/tmux-continuum.git ~/.tmux/plugins/tmux-continuum
```

And [toca](https://github.com/paulosergioamorim/toca), used by the `t` alias:

```sh
go install github.com/paulosergioamorim/toca@latest
```

Stow does not overwrite existing files, so move any conflicting ones away first.

To link or unlink a single package:

```sh
stow kitty
stow -D kitty
```

## Keybindings

### Sway

`Super` is the modifier.

| Keys | Action |
| --- | --- |
| `Super+Enter` | Open kitty |
| `Super+d` | Open wofi |
| `Super+Shift+q` | Close window |
| `Super+Escape` | Lock the screen |
| `Super+Shift+e` | Exit Sway, with confirmation |
| `Super+h/j/k/l` | Move focus |
| `Super+Shift+h/j/k/l` | Move window |
| `Super+r` | Resize mode |
| `Super+p`, then `u` / `i` | Screenshot the screen to file / clipboard |
| `Super+p`, then `o` / `p` | Screenshot a region to file / clipboard |

### tmux

The prefix is `Ctrl+Space`.

| Keys | Action |
| --- | --- |
| `prefix`, then `"` / `%` | Split below / to the right |
| `prefix`, then `h/j/k/l` | Move focus |
| `prefix`, then `H/J/K/L` | Resize pane |
| `prefix`, then `Backspace` | Last session |
| `prefix`, then `[` | Copy mode: `v` selects, `Ctrl+v` toggles block, `y` copies, `_` goes to the first non-blank |
| `prefix`, then `r` | Reload the config |
| `prefix`, then `Ctrl+s` / `Ctrl+r` | Save / restore sessions; also automatic, every 5 minutes and on start |

## Shell aliases and functions

- `t`: alias for [toca](https://github.com/paulosergioamorim/toca), which opens or resumes a tmux session for a project. Completes project names with `Tab`.
- `y`: open yazi and `cd` to the last directory on exit.

## License

[MIT](LICENSE)

# dotfiles

My terminal, editor and window manager setup. Works on Linux (i3) and macOS (AeroSpace).

## Install

```bash
git clone https://github.com/ayeangad/dotfiles ~/dotfiles
cd ~/dotfiles
./install.sh --deps   # first time: also installs oh-my-zsh, zsh plugins, and the Brewfile on macOS
./install.sh          # later: just relink
```

`install.sh` symlinks every config into place. Anything already there is moved to
`~/.dotfiles-backup/<timestamp>/` first. Edits to the live files land straight in this repo.

Clone to `~/dotfiles`: the i3 wallpaper path points there.

## What's here

| Folder | Linked to | Platform |
|---|---|---|
| `zsh/.zshrc` | `~/.zshrc` | both |
| `tmux/tmux.conf` | `~/.tmux.conf` | both |
| `ghostty/` | `~/.config/ghostty` | both |
| `nvim/` (LazyVim) | `~/.config/nvim` | both |
| `git/gitconfig` | `~/.gitconfig` | both |
| `btop/btop.conf` | `~/.config/btop/btop.conf` | both |
| `i3/`, `i3status/`, `rofi/` | `~/.config/...` | Linux |
| `x11/xinitrc` | `~/.xinitrc` | Linux |
| `keyd/default.conf` | `/etc/keyd/default.conf` (copied with sudo) | Linux |
| `wallpaper/` | used by i3 | Linux |
| `macos/aerospace.toml` | `~/.aerospace.toml` | macOS |
| `macos/Brewfile` (incl. Raycast) | `brew bundle` | macOS |

## Keys that carry over

**tmux** (same on both): prefix is `Ctrl+a`; `prefix h/j/k/l` moves between panes; `Ctrl+Tab` / `Ctrl+Shift+Tab` switches windows (Ghostty sends the escape codes for these); vi copy mode; mouse on.

**Caps Lock**: on Linux, keyd makes it tap for Escape, hold for Control, and Escape becomes Caps Lock. On macOS, set System Settings → Keyboard → Keyboard Shortcuts → Modifier Keys → Caps Lock key to Escape (no extra app).

**Window manager**: i3's `Super` is `Option` in AeroSpace, because macOS owns the Cmd shortcuts.

| Action | i3 (Linux) | AeroSpace (macOS) |
|---|---|---|
| Focus left/down/up/right | `Super + j k l ;` | `Option + j k l ;` |
| Move window | `Super+Shift + j k l ;` | `Option+Shift + j k l ;` |
| Workspace 1–10 | `Super + 1..0` | `Option + 1..0` |
| Send window to workspace | `Super+Shift + 1..0` | `Option+Shift + 1..0` |
| Split horizontal / vertical | `Super + h` / `v` | `Option + h` / `v` |
| Fullscreen | `Super + f` | `Option + f` |
| Stacking / tabbed / toggle split | `Super + s` / `w` / `e` | `Option + s` / `w` / `e` |
| Float toggle | `Super+Shift+Space` | `Option+Shift+Space` |
| Resize mode | `Super + r` | `Option + r` |
| Terminal | `Super + Enter` | `Option + Enter` (Ghostty) |
| Close window | `Super+Shift+q` | `Option+Shift+q` |
| Screenshot | `Super+Shift+s` (flameshot) | `Option+Shift+s` (to clipboard) |
| App launcher | `Super + d` (rofi) | `Option + d` (Raycast; set the hotkey in Raycast settings) |

**zsh**: vi mode, `Ctrl+Backspace` deletes a word, `h/j/k/l` moves through the completion menu.

## Per-machine files (not in git)

- `~/.zshrc.local`: secrets, API keys, machine-only PATHs
- `~/.gitconfig.local`: `safe.directory` entries and absolute paths
- `ghostty/config.local`: font size and other per-machine overrides (the macOS one is created by `install.sh`)

# 💤 LazyVim

My [LazyVim](https://lazyvim.github.io/installation) config, kept in one git
repo and shared between Linux and Windows.

Refer to the [documentation](https://lazyvim.github.io/installation) to get
started.

## Requirements

- Neovim >= 0.10
- `git` (lazy.nvim bootstraps itself by cloning)
- A [Nerd Font](https://www.nerdfonts.com/) for icons
- A true-color terminal (Windows Terminal, kitty, alacritty, foot, ...)

## Install

### Linux

```sh
git clone git@github.com:Thanaraklee/nvim.git ~/.config/nvim
nvim   # lazy.nvim installs the plugins, then restart once
```

### Windows

Neovim on Windows reads its config from `%LOCALAPPDATA%\nvim`, **not**
`~/.config/nvim`. In PowerShell:

```powershell
git clone git@github.com:Thanaraklee/nvim.git "$env:LOCALAPPDATA\nvim"
nvim
```

First launch installs the plugins; close and reopen `nvim` once. Run
`:Lazy sync` afterwards to match `lazy-lock.json`.

## Updating

Same flow on both machines:

```sh
git pull
```

then `:Lazy sync` inside Neovim. `lazy-lock.json` is committed, so both
machines end up on the same plugin versions.

## Portability notes

- `lua/plugins/theme.lua` reads Omarchy's active theme state file when it
  exists (Linux) and falls back to `tokyonight-night` anywhere else. It used to
  be a symlink into `~/.local/state/omarchy/`, which does not survive a copy to
  Windows.
- `lua/config/remote_clipboard.lua` handles Wayland/tmux/SSH clipboard
  sharing. It returns immediately on Windows, where the native clipboard
  provider already works.
- Nothing else in this config references Linux-only paths or binaries.

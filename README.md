# dotfiles

Personal shell + terminal config.

## Structure

| File | What |
|------|------|
| `.zshrc` | Zsh config — history, completion, aliases, `extract`/sudo-toggle functions, tool init, plugins. Sources `~/.zshrc.local` for per-machine overrides (not synced). |
| `kitty.conf` | Kitty terminal config. Font: Anonymous Pro. Theme: Gruvbox Material Dark Soft via `include current-theme.conf`. Rest is annotated defaults. |

## Required packages

Shell tools (referenced in `.zshrc`):

- [eza](https://github.com/eza-community/eza) — `ls`/`ll`/`tree`
- [bat](https://github.com/sharkdp/bat) — `cat`
- [zoxide](https://github.com/ajeetdsouza/zoxide) — `z` jump
- [fzf](https://github.com/junegunn/fzf) — Ctrl+R / Ctrl+T fuzzy find
- [starship](https://starship.rs) — prompt
- git

Zsh plugins (clone into `~/.zsh/`):

- [zsh-autosuggestions](https://github.com/zsh-users/zsh-autosuggestions)
- [zsh-syntax-highlighting](https://github.com/zsh-users/zsh-syntax-highlighting) — must load last

Terminal:

- [kitty](https://sw.kovidgoyal.net/kitty/)
- Anonymous Pro font

# ============================================================
#  ~/.zshrc Configuration Julian
# ============================================================

# ---- History -----------------------------------------------
# Where history lives, and how much to keep.
HISTFILE=~/.zsh_history
HISTSIZE=50000 			# lines kept in memory this session
SAVEHIST=50000	 		# lines written to the file
setopt SHARE_HISTORY 		# new tabs see commands from other tabs live
setopt HIST_IGNORE_DUPS		# don't record duplicates of commands
setopt HIST_IGNORE_SPACE	# a command starting with space is not recorded
setopt HIST_VERIFY		# expand !! etc. onto the line instead of blind

# ---- Sane shell behavior ----------------------------------
setopt AUTO_CD			# type a dir name alone to cd into it
setopt INTERACTIVE_COMMENTS	# allow # comments when typing interactively
#setopt NO_BEEP			# stop terminal bell

# ---- Completion -------------------------------------------
# Native zsh completion. compinit builds the completion system.
# Must run BEFORE plugins that register completions.
autoload -Uz compinit && compinit
zstyle ':completion:*' menu select	# arrow-key selectable menu
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}' # case-insensitive match

# ---- Default Editors --------------------------------------
export EDITOR="nvim"
export VISUAL="nvim"

# ---- Aliases ----------------------------------------------
alias g='git'
alias ls='eza'
alias ll='eza -lah --group-directories-first --git'
alias tree='eza --tree'
alias ..='cd ..'
alias ...='cd ../..'
alias cat='bat --paging=never'
alias v='nvim'

# ---- Functions -------------------------------------------
extract() {
  case "$1" in
    *.tar.gz|*.tgz)	tar xzf "$1" ;;
    *.tar.bz2|*.tbz2)	tar xjf "$1" ;;
    *.tar.xz)		tar xJf "$1" ;;
    *.tar)		tar xf "$1" ;;
    *.gz)		gunzip "$1" ;;
    *.zip) 		unzip "$1" ;;
    *) echo "don't know how to extract '$1'" ;;
  esac
}

function y() {
      local tmp="$(mktemp -t "yazi-cwd.XXXXXX")" cwd
      yazi "$@" --cwd-file="$tmp"
      IFS= read -r -d '' cwd < "$tmp"
      [ -n "$cwd" ] && [ "$cwd" != "$PWD" ] && builtin cd -- "$cwd"
      rm -f -- "$tmp"
}

# ---- Keybinds --------------------------------------------
sudo-command-line() {
  [[ -z $BUFFER ]] && zle up-history
  if [[ $BUFFER == sudo\ * ]]; then
    BUFFER="${BUFFER#sudo }"
  else
    BUFFER="sudo $BUFFER"
  fi
  zle end-of-line
}
zle -N sudo-command-line
bindkey '\e\e' sudo-command-line

# ---- Standalone tools ------------------------------------
# eval $("tool init zsh)" = tool prints zsh code, eval runs it.
eval "$(zoxide init zsh)"	# 'z foo' jumps to recent dir matching foo
eval "$(fzf --zsh)"		# Ctrl+R fuzzy history, Ctrl+T fuzzy file find
eval "$(starship init zsh)"	# the git-aware prompt

# ---- Plugins: ORDER MATTERS here -------------------------
# autosuggestions first...
source ~/.zsh/zsh-autosuggestions/zsh-autosuggestions.zsh
# ...syntax-highlighting MUST be sourced LAST of everything.
# It hooks the line editor and expects to wrap all other widgets.
source ~/.zsh/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

# ---- Machine-specific overrides (not synced) ---------------
# Load ~/.zshrc.local if it exists. Holds per-machine exports,
# PATHs, and env — different on Mac vs Linux. The [[ -f ]] guard
# means the home Linux box just skips it silently.
[[ -f ~/.zshrc.local ]] && source ~/.zshrc.local

fastfetch -c ~/.config/fastfetch/minimal.jsonc

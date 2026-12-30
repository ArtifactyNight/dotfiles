# --- Homebrew ---------------------------------------------------------------
[[ -x /opt/homebrew/bin/brew ]] && eval "$(/opt/homebrew/bin/brew shellenv)"

# --- Environment and PATH ---------------------------------------------------
export BUN_INSTALL="$HOME/.bun"
export PNPM_HOME="$HOME/Library/pnpm"

typeset -U path  # drop duplicate entries
path=(
  "$HOME/.stripe/bin"
  "$HOME/.polar/bin"
  "$HOME/.opencode/bin"
  "$PNPM_HOME/bin"
  "$HOME/.grok/bin"
  /opt/homebrew/opt/libpq/bin
  "$HOME/.local/bin"
  "$BUN_INSTALL/bin"
  "$HOME/.cargo/bin"
  /opt/homebrew/opt/openjdk@21/bin
  $path
  "$HOME/.pub-cache/bin"
)

# --- Zinit ------------------------------------------------------------------
ZINIT_HOME="${XDG_DATA_HOME:-$HOME/.local/share}/zinit/zinit.git"
if [[ ! -d $ZINIT_HOME ]]; then
  mkdir -p "${ZINIT_HOME:h}"
  git clone https://github.com/zdharma-continuum/zinit.git "$ZINIT_HOME"
fi
source "$ZINIT_HOME/zinit.zsh"

# --- Completion -------------------------------------------------------------
# Completion sources must be on fpath before compinit.
zinit light zsh-users/zsh-completions
fpath=("$HOME/.grok/completions/zsh" $fpath)

zinit snippet OMZP::git
zinit snippet OMZP::command-not-found

autoload -Uz compinit && compinit
zinit cdreplay -q

[[ -s $BUN_INSTALL/_bun ]] && source "$BUN_INSTALL/_bun"

# --- Plugins (syntax highlighting goes last) --------------------------------
zinit light paulirish/git-open
zinit light zsh-users/zsh-autosuggestions
zinit light zdharma-continuum/fast-syntax-highlighting

# --- Keybindings ------------------------------------------------------------
bindkey -e
bindkey '^p' history-search-backward
bindkey '^n' history-search-forward
bindkey '^[w' kill-region
bindkey '\e[1;3D' backward-word
bindkey '\e[1;3C' forward-word

# --- History ----------------------------------------------------------------
HISTFILE="$HOME/.zsh_history"
HISTSIZE=100000
SAVEHIST=$HISTSIZE
setopt share_history
setopt hist_ignore_space
setopt hist_ignore_all_dups
setopt hist_save_no_dups
setopt hist_find_no_dups

# --- Aliases ----------------------------------------------------------------
(( $+commands[eza] )) && alias ls='eza --icons --group-directories-first'
alias c='clear'
alias taze='nlx taze'

# --- Tools ------------------------------------------------------------------
(( $+commands[fzf] )) && eval "$(fzf --zsh)"
(( $+commands[zoxide] )) && eval "$(zoxide init --cmd cd zsh)"
# (( $+commands[atuin] )) && eval "$(atuin init zsh)"

# mise goes after PATH changes so its runtimes take priority.
(( $+commands[mise] )) && eval "$(mise activate zsh)"

# --- Prompt -----------------------------------------------------------------
(( $+commands[starship] )) && eval "$(starship init zsh)"

# --- environment ---
export EDITOR=nvim
export PAGER=less
export PNPM_HOME="$HOME/.local/share/pnpm"

typeset -U path # no duplicate entries
path=("$PNPM_HOME" "$HOME/.local/bin" $path "$(go env GOPATH)/bin")

# --- history ---
HISTFILE=~/.zsh_history
HISTSIZE=50000
SAVEHIST=50000
setopt SHARE_HISTORY HIST_IGNORE_DUPS HIST_FIND_NO_DUPS HIST_IGNORE_SPACE

# --- options and prompt ---
bindkey -e # emacs keybind
setopt AUTO_CD CORRECT
# user@host only over SSH
PROMPT=" ${SSH_CONNECTION:+%n@%m }%F{green}%~%f
 $ "

# --- completion ---
eval "$(dircolors -b)"
autoload -Uz compinit && compinit
zstyle ":completion:*" matcher-list "m:{a-z}={A-Za-z}"
zstyle ":completion:*" menu select
zstyle ":completion:*" list-colors "${(s.:.)LS_COLORS}"

# --- aliases ---
alias ls="ls --color=auto"
alias ll="ls -larth --color=auto"
alias grep="grep --color=auto"
alias t="toca"

# --- tools ---
source <(fzf --zsh)
source <(toca --zsh)
eval "$(zoxide init zsh)"

# --- functions ---
# open yazi and cd to the last visited directory on exit
y() {
    local tmp="$(mktemp -t "yazi-cwd.XXXXXX")" cwd
    command yazi "$@" --cwd-file="$tmp"
    IFS= read -r -d '' cwd < "$tmp"
    [ "$cwd" != "$PWD" ] && [ -d "$cwd" ] && builtin cd -- "$cwd"
    rm -f -- "$tmp"
}

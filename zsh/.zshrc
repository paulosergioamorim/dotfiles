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

# --- tools ---
source <(fzf --zsh)
eval "$(zoxide init zsh)"

# --- functions ---
# open (or resume) a tmux session for a project
t() {
    local dir name
    if (( $# )); then
        dir=${1:A}
    else
        dir=$(find ~/programs -mindepth 1 -maxdepth 1 -type d | fzf)
    fi
    [[ -d $dir ]] || return 1

    name=${${dir:t}//[.:]/_}
    if [[ -n $TMUX ]]; then
        tmux has-session -t "=$name" 2>/dev/null || tmux new -ds "$name" -c "$dir"
        tmux switch-client -t "=$name"
    else
        tmux new -As "$name" -c "$dir"
    fi
}

# open yazi and cd to the last visited directory on exit
y() {
    local tmp="$(mktemp -t "yazi-cwd.XXXXXX")" cwd
    command yazi "$@" --cwd-file="$tmp"
    IFS= read -r -d '' cwd < "$tmp"
    [ "$cwd" != "$PWD" ] && [ -d "$cwd" ] && builtin cd -- "$cwd"
    rm -f -- "$tmp"
}

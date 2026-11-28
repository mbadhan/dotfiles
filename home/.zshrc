(( ${+ZPROF} )) && zmodload zsh/zprof

bindkey -e
autoload -U compinit && compinit
autoload -U colors && colors
setopt COMPLETE_IN_WORD
setopt APPEND_HISTORY
setopt INC_APPEND_HISTORY
setopt SHARE_HISTORY

export LANG=en_US.UTF-8
export MANPATH="/usr/local/man:$MANPATH"
export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="robbyrussell"
CASE_SENSITIVE="true"
DISABLE_UNTRACKED_FILES_DIRTY="true"
plugins=(git mise)


zstyle ':omz:update' mode auto
zstyle ':omz:update' frequency 13
zstyle ':omz:update' cooldown 10
source $ZSH/oh-my-zsh.sh

if [[ $SSH_CONNECTION ]]; then
  export EDITOR='vim'
else
  export EDITOR='nvim'
fi

if [ -S "$SSH_AUTH_SOCK" ] && [ "$SSH_AUTH_SOCK" != "/tmp/ssh-agent-stable.sock" ]; then
    ln -sf "$SSH_AUTH_SOCK" /tmp/ssh-agent-stable.sock
fi
export SSH_AUTH_SOCK=/tmp/ssh-agent-stable.sock

eval "$($HOME/.local/bin/mise activate zsh)"
eval "$(starship init zsh)"

(( ${+ZPROF} )) && zprof
# Added by AIM CLI
export PATH="$HOME/.aim/mcp-servers:$PATH"


k() {
    local sub="$1"
    (( $# )) && shift

    case "$sub" in
        k)  kiro-cli chat --trust-all-tools --trust-workspace "$@" ;;
        ks) kiro-cli chat --trust-all-tools --trust-workspace --sessions "$@" ;;
        c)  claude --dangerously-skip-permissions "$@" ;;
        cs) claude --dangerously-skip-permissions --resume "$@" ;;
        *)
            echo "usage: k {k|ks|c|cs} [args...]" >&2
            echo "  k   kiro-cli chat (trusted)    ks  kiro-cli session dashboard" >&2
            echo "  c   claude (skip permissions)  cs  claude session picker" >&2
            return 1
            ;;
    esac
}

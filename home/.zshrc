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

(( ${+ZPROF} )) && zprof
# Added by AIM CLI
export PATH="$HOME/.aim/mcp-servers:$PATH"


k() {
    local cmd="$1"
    shift

    SELECT=false
    FLAGS=""
    case "$1" in 
        k*)
            FLAGS="--trust-all-tools --trust-workspace"
            ;;
        ks)
            FLAGS="--session"
            ;;
        c)
            FLAGS="--dangerously-skip-permissions"
            ;;
        cs)
            FLAGS=""
            ;;
        *)
            exit 1;
            ;;
    esac

    

}

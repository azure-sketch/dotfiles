# 非対話なら何もしない
case $- in *i*) ;; *) return;; esac

# ---- history ----
HISTCONTROL=ignoreboth
HISTSIZE=100000
HISTFILESIZE=2000
shopt -s histappend

# ---- shell options ----
shopt -s checkwinsize
shopt -s globstar
[ -x /usr/bin/lesspipe ] && eval "$(SHELL=/bin/sh lesspipe)"

# ---- alias ----
[ -f ~/.bash_aliases ] && . ~/.bash_aliases

# ---- ssh-agent (1Password via npiperelay) ----
export SSH_AUTH_SOCK="$HOME/.ssh/agent.sock"

# ---- tools (completion > activation) ----
if ! shopt -oq posix; then
    if [ -f /usr/share/bash-completion/bash_completion ]; then
        . /usr/share/bash-completion/bash_completion
    elif [ -f /etc/bash_completion ]; then
        . /etc/bash_completion
    fi
fi

eval "$(mise activate bash)"
eval "$(fzf --bash)"
eval "$(zoxide init bash)"
eval "$(starship init bash)"

# 非対話なら何もしない
case $- in *i*) ;; *) return;; esac

# ---- history ----
HISTCONTROL=ignoreboth
HISTSIZE=1000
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
if ! ss -lx 2>/dev/null | grep -q "$SSH_AUTH_SOCK"; then
  rm -f "$SSH_AUTH_SOCK"
  (setsid socat UNIX-LISTEN:"$SSH_AUTH_SOCK",fork \
    EXEC:"npiperelay.exe -ei -s //./pipe/openssh-ssh-agent",nofork \
    >/dev/null 2>&1 &)
fi

# ---- tools (completion > activation) ----
if ! shopt -oq posix; then
    if [ -f /usr/share/bash-completion/bash_completion ]; then
        . /usr/share/bash-completion/bash_completion
    elif [ -f /etc/bash_completion ]; then
        . /etc/bash_completion
    fi
fi

eval "$(mise activate bash)"
eval "$(starship init bash)"

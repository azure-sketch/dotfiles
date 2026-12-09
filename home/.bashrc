# If not running interactively, don't do anything
case $- in
    *i*) ;;
    *) return;;
esac

# editor
export VISUAL=nano
export EDITOR=nano

# history
## スペースから始まるコマンドと、連続する同一コマンドは履歴に残さない
HISTCONTROL=ignoreboth
## 既存の履歴ファイルを上書きせず、末尾に追記
shopt -s histappend
## メモリ上に保持する履歴の最大件数
HISTSIZE=1000
## .bash_history に保存する履歴の最大件数
HISTFILESIZE=2000

# bash
## 行折り返しの再計算
shopt -s checkwinsize
## ワイルドカード ** の有効化
shopt -s globstar

# lesspipe
[ -x /usr/bin/lesspipe ] && eval "$(SHELL=/bin/sh lesspipe)"

# chroot
if [ -z "${debian_chroot:-}" ] && [ -r /etc/debian_chroot ]; then
    debian_chroot=$(cat /etc/debian_chroot)
fi

# prompt
case "$TERM" in
    xterm-color|*-256color) color_prompt=yes;;
esac

#force_color_prompt=yes

if [ -n "$force_color_prompt" ]; then
    if [ -x /usr/bin/tput ] && tput setaf 1 >&/dev/null; then
        color_prompt=yes
    else
        color_prompt=
    fi
fi

if [ "$color_prompt" = yes ]; then
    PS1='${debian_chroot:+($debian_chroot)}\[\033[01;32m\]\u@\h\[\033[00m\]:\[\033[01;34m\]\w\[\033[00m\]\$ '
else
    PS1='${debian_chroot:+($debian_chroot)}\u@\h:\w\$ '
fi
unset color_prompt force_color_prompt

# alias
if [ -x /usr/bin/dircolors ]; then
    test -r ~/.dircolors && eval "$(dircolors -b ~/.dircolors)" || eval "$(dircolors -b)"
    alias ls='ls --color=auto'
    alias grep='grep --color=auto'
    alias fgrep='fgrep --color=auto'
    alias egrep='egrep --color=auto'
fi
alias ll='ls -alF'
alias la='ls -A'
alias l='ls -CF'
alias ldoc='lazydocker'
## 長時間かかる処理が終わったときの通知
alias alert='notify-send --urgency=low -i "$([ $? = 0 ] && echo terminal || echo error)" "$(history|tail -n1|sed -e '\''s/^\s*[0-9]\+\s*//;s/[;&|]\s*alert$//'\'')"'

# .bash_aliases
if [ -f ~/.bash_aliases ]; then
    . ~/.bash_aliases
fi

# function
## ディレクトリを作成してそこに移動
mkcd() {
    mkdir -p "$1" && cd "$1"
}

## 引数付きlazygit
lg() {
    if [[ "$#" -eq 0 ]]; then
        lazygit
	return
    fi

    cd "$1" || return

    if git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
        lazygit
    fi
}

# browser
export BROWSER=xdg-open

eval "$(mise activate bash)"

# completion
if ! shopt -oq posix; then
    if [ -f /usr/share/bash-completion/bash_completion ]; then
        . /usr/share/bash-completion/bash_completion
    elif [ -f /etc/bash_completion ]; then
        . /etc/bash_completion
    fi
fi

eval "$(starship init bash)"

# ---- alias ----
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
alias lg='lazygit'
alias ldoc='lazydocker'

# ---- functions ----
mkcd() {
    mkdir -p "$1" && cd "$1"
}

up() {
  local d=""
  local limit="${1:-1}"
  for ((i=1; i <= limit; i++)); do
    d="../$d"
  done
  cd "$d" || return
}

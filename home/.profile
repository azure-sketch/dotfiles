# ---- PATH ----
for d in "$HOME/bin" "$HOME/.local/bin"; do
    [ -d "$d" ] && PATH="$d:$PATH"
done
unset d

export PATH
[ -f "$HOME/.cargo/env" ] && . "$HOME/.cargo/env"

# ---- locale ----
export LANG=ja_JP.utf8
export LANGUAGE=ja_JP:ja

# ---- default apps ----
export EDITOR=nano
export VISUAL=nano
export BROWSER=xdg-open

# ---- color setting ----
export COLORTERM=truecolor

# ---- ssh-agent (1Password) ----
export SSH_AUTH_SOCK="$HOME/.1password/agent.sock"

# ---- fzf ----
export FZF_DEFAULT_COMMAND='fd --type f --hidden --follow --exclude .git'
export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
export FZF_ALT_C_COMMAND='fd --type d --hidden --follow --exclude .git'
export FZF_DEFAULT_OPTS='--height=60% --layout=reverse --border --info=inline-right'
export FZF_CTRL_T_OPTS="
  --preview 'bat -n --color=always --line-range :500 {}'
  --bind 'ctrl-/:change-preview-window(down|hidden|)'"
export FZF_ALT_C_OPTS="--preview 'eza --color=always --tree --level=2 --icons=auto {}'"

# ---- zoxide ----
export _ZO_FZF_OPTS="$FZF_DEFAULT_OPTS --preview 'eza --tree --level=2 --color=always --icons {2..}'"

# ---- load .bashrc ----
if [ -n "$BASH_VERSION" ] && [ -f "$HOME/.bashrc" ]; then
    . "$HOME/.bashrc"
fi

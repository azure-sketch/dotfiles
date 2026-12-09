# ---- PATH ----
for d in "$HOME/bin" "$HOME/.local/bin"; do
    [ -d "$d" ] && PATH="$d:$PATH"
done
unset d

export PATH
[ -f "$HOME/.cargo/env" ] && . "$HOME/.cargo/env"

vscode_bin="$LOCALAPPDATA/Programs/Microsoft VS Code/bin"
[ -d "$vscode_bin" ] && export PATH="$PATH:$vscode_bin"
unset vscode_bin

# ---- locale ----
export LANG=ja_JP.utf8
export LANGUAGE=ja_JP:ja

# ---- default apps ----
export EDITOR=nano
export VISUAL=nano
export BROWSER=xdg-open

# ---- ssh-agent ----
if [ -z "$SSH_AUTH_SOCK" ]; then
    RUNNING_AGENT="$(ps -ax | grep 'ssh-agent -s' | grep -v grep | wc -l | tr -d '[:space:]')"
    if [ "$RUNNING_AGENT" = "0" ]; then
        ssh-agent -s &> "$HOME/.ssh/ssh-agent"
    fi
    eval "$(cat "$HOME/.ssh/ssh-agent")" > /dev/null
    ssh-add 2> /dev/null
fi

# ---- load .bashrc (末尾) ----
if [ -n "$BASH_VERSION" ] && [ -f "$HOME/.bashrc" ]; then
    . "$HOME/.bashrc"
fi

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

# ---- color setting ----
export COLORTERM=truecolor

# ---- load .bashrc (末尾) ----
if [ -n "$BASH_VERSION" ] && [ -f "$HOME/.bashrc" ]; then
    . "$HOME/.bashrc"
fi

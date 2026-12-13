# dotfiles

Managed with [mise](https://mise.jdx.dev/)

## Setup (for Linux)

```bash
sudo apt update && sudo apt install -y git curl
curl -fsSL https://mise.run | sh
```

```bash
git clone https://github.com/azure-sketch/dotfiles ~/.dotfiles
cd ~/.dotfiles && ~/.local/bin/mise trust && ~/.local/bin/mise bootstrap
```

Restart Bash

```bash
exec bash -l
```

# dotfiles

Managed with [mise](https://mise.jdx.dev/)

## Requirements

- Bash (Linux / WSL2)
- 1Password App (Linux / Win)

## Setup

Back up existing `~/.bashrc` and `~/.profile` before running.

```bash
sudo apt update && sudo apt install -y curl ca-certificates
curl -fsSL https://mise.run | sh
export PATH="$HOME/.local/bin:$PATH"
```

### Linux

```bash
mise bootstrap -y \
  --from https://github.com/azure-sketch/dotfiles.git \
  --from-dir ~/.dotfiles \
  --config-dir .config/mise
```

### WSL

`/etc/wsl.conf`
```conf
[boot]
systemd=true
```

```bash
mise -E wsl bootstrap -y --save-env \
  --from https://github.com/azure-sketch/dotfiles.git \
  --from-dir ~/.dotfiles \
  --config-dir .config/mise
```

### Restart Bash

```bash
exec bash -l
```

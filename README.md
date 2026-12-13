# dotfiles

Managed with [mise](https://mise.jdx.dev/)

## Setup (for WSL2)

`/etc/wsl.conf`
```conf
[boot]
systemd=true
```

## Setup (for Linux)

```bash
sudo apt update && sudo apt install -y curl ca-certificates
curl -fsSL https://mise.run | sh
```

```bash
~/.local/bin/mise bootstrap --from https://github.com/azure-sketch/dotfiles.git --from-dir ~/.dotfiles --config-dir .config/mise
```

```bash
exec bash -l
```

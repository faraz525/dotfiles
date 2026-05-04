# dotfiles

Personal shell configuration for macOS.

## Files

| File | Purpose |
|------|---------|
| `.zshrc` | Main Zsh config (Oh My Zsh, zplug, NVM, AWS CDK) |
| `.zshenv` | Cargo/Rust environment |
| `.bashrc` | Bash fallback config |
| `.zshrc.pre-oh-my-zsh` | Pre-Oh My Zsh snapshot |
| `.p10k.zsh` | Powerlevel10k prompt config |

## Setup on a new Mac

### 1. Install prerequisites

```bash
# Homebrew
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

# Oh My Zsh
sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"

# zplug
brew install zplug

# NVM
curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.39.7/install.sh | bash

# Rust/Cargo
curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh
```

### 2. Clone and symlink

```bash
git clone https://github.com/farazq638/dotfiles.git ~/dotfiles

# Symlink config files
ln -sf ~/dotfiles/.zshrc ~/.zshrc
ln -sf ~/dotfiles/.zshenv ~/.zshenv
ln -sf ~/dotfiles/.bashrc ~/.bashrc
ln -sf ~/dotfiles/.p10k.zsh ~/.p10k.zsh

# Reload shell
source ~/.zshrc
```

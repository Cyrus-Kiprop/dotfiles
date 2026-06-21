# Dotfiles

My optimized development environment, tailored for high-performance coding and a modern aesthetic.

## 🛠 Features
- **Neovim**: Optimized for **Ruby/Rails**, **JavaScript/TypeScript**, and **DevOps**.
- **Tmux**: Modern dashboard with system monitoring and Tokyo Night Moon theme.
- **Kitty**: Industry-standard performance with JetBrainsMono Nerd Font.

## 🚀 Quick Start (New Machine)

### 1. Prerequisites
Ensure you have the core tools installed (ideally via Homebrew):
```bash
brew install nvim tmux kitty ripgrep fd yarn
brew install --cask font-jetbrains-mono-nerd-font
```

### 2. Clone the Repository
```bash
git clone https://github.com/Cyrus-Kiprop/dotfiles.git ~/dotfiles
cd ~/dotfiles
```

### 3. Create Symlinks
Link the config files to their expected locations:
```bash
mkdir -p ~/.config

# Neovim — remove existing directory first if present
rm -rf ~/.config/nvim
ln -s ~/dotfiles/nvim ~/.config/nvim

# Kitty
ln -s ~/dotfiles/kitty ~/.config/kitty

# Tmux
ln -s ~/dotfiles/tmux/tmux.conf ~/.tmux.conf
```

### 4. Install Plugin Managers
Install the managers that handle your extensions:

**Tmux (TPM):**
```bash
git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm
```

### 5. Install system dependencies

Some tools are not available through Mason and must be installed globally.

**shfmt** (shell script formatter):
```bash
curl -sS https://webi.sh/shfmt | sh; \
source ~/.config/envman/PATH.env
```

**eslint** (JS / TS linter):
```bash
yarn global add eslint
```

**stylelint** (CSS / SCSS linter):
```bash
yarn global add stylelint stylelint-config-standard
```

**haml-lint** (Haml linter) — auto-installed by Mason, but requires Ruby on PATH:
```bash
gem install haml_lint
```

### 6. Finalize
- **Tmux**: Open tmux and press `Prefix + I` to install plugins.
- **Neovim**: Open nvim; `lazy.nvim` will automatically bootstrap and install all plugins.

---
*Created with care for a snappy development experience.*

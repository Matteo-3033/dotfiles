# Dotfiles

## Overview

This repository contains configuration files for various tools and utilities aimed at improving your terminal experience. Below is a list of programs, dependencies, and setup instructions.

---

## Programs

This repository contains configuration files for the following programs:

- **atuin**: Enhanced shell history database
- **bat**: Improved `cat` command
- **btop**: Advanced system monitor (alternative to `htop`)
- **Kitty / Alacritty**: Terminal emulators
- **fastfetch**: System information tool
- **Neovim**: A good editor
- **oh-my-posh / starship**: Customizable prompts
- **shellfirm**: Warnings for dangerous commands
- **Herdr**: Terminal multiplexer
- **yazi**: Terminal file manager
- **zoxide**: Smarter `cd` command
- **eza**: Modern replacement for `ls`
- **zsh**: Z shell
- **tldr**: Better man

It is not required to install all these programs to use this repository—these are just the programs I use in my daily workflow. Feel free to customize it as you like.

---

## Dependencies

Before proceeding with the installation, ensure the following dependencies are installed for full functionality:

- **A nerd font**: Required for proper font rendering in terminals
- **fd**: Fast and user-friendly alternative to `find`
- **ffmpeg**: For multimedia processing
- **ffmpegthumbnailer**: Generate video thumbnails
- **fzf**: Fuzzy finder
- **gcc**: C/C++ compiler
- **jq**: Command-line JSON parser
- **lazygit**: Git CLI interface
- **nvm**: Node.js version manager
- **poppler**: PDF previews
- **python**: Python runtime
- **pyenv**: Python environments manager
- **pyenv-virtualenv**: Python virtual environments manager
- **ripgrep**: High-performance text search tool
- **stow**: For managing symlinks
- **unzip**: Extract `.zip` files
- **xclip**: Clipboard management
- **mpv**: Media player
- **viu**: Terminal image viewer
- **graphviz**: Graph visualization tool
- **rust**: Programming language (optional, for specific plugins)
- **rust-analyzer**: Language server for Rust
- **exiftool**: Metadata reader/writer
- **resvg**: SVG rendering library
- **colorscripts**: Collection of terminal color scripts

---

## Installation

1. Clone the repository and initialize its submodules:

    ```bash
    git clone --recurse-submodules <repository-url>
    ```

### Manual Configuration

#### Neovim

1. Navigate to the Neovim data directory (create it if it does not exist):
    ```bash
    mkdir -p ~/.local/share/nvim
    cd ~/.local/share/nvim
    ```
2. Set up a Python virtual environment and install Neovim requirements:
    ```bash
    python -m venv python
    cd python
    source bin/activate
    pip install pynvim mypy debugpy
    ```
3. Install Node.js:
    ```bash
    nvm install 20
    nvm use 20
    npm install -g neovim
    ```
4. Install Rust:
    ```bash
    rustup component add rust-analyzer
    ```
5. Open Neovim to install required plugins:
    ```bash
    nvim
    ```

#### Oh-My-Zsh

1. Install Oh-My-Zsh:
    ```bash
    sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
    ```
2. Remove the existing `.zshrc` file:
    ```bash
    rm ~/.zshrc
    ```
3. Re-run the following command to apply the new configuration:
    ```bash
    stow .
    ```

### Confirm Configuration

```bash
stow .
```

---

Feel free to modify and adapt these configurations to suit your workflow.

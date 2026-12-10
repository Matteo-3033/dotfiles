if [ -n "$KITTY_WINDOW_ID" ]; then 
    alias icat="kitty +kitten icat"
    if [ -z "$TMUX" ]; then
        alias ssh="kitty +kitten ssh"
    fi
fi
HISTFILE=~/.history
HISTSIZE=50000
SAVEHIST=50000

DISABLE_AUTO_TITLE="true"

# System info
if [[ "$TERM_PROGRAM" != "vscode" && -z "$NVIM" ]]; then
    DISPLAY="" fastfetch
fi

# zsh-newuser-install configuration
setopt autocd nomatch HIST_IGNORE_ALL_DUPS SHARE_HISTORY HIST_IGNORE_SPACE
unsetopt beep extendedglob
bindkey -v

zstyle :compinstall filename '~/.zshrc'
# End of lines configured by zsh-newuser-install

alias grep='grep --color=auto'

# Environment variables
export ZSH="$HOME/.oh-my-zsh"
export ANDROID_HOME=/home/matteo/Android/Sdk
export CUDA_HOME=/opt/cuda
export LD_LIBRARY_PATH=$CUDA_HOME/lib64:$LD_LIBRARY_PATH
export PATH=$PATH:$HOME/.local/bin
export PATH=$PATH:$HOME/scripts
export PATH=$PATH:$CUDA_HOME/bin
export PATH=$PATH:$HOME/go/bin
export MANPATH="/usr/local/man:$MANPATH"
export EDITOR="nvim"
export ARCHFLAGS="-arch x86_64"
export NVM_DIR="$HOME/.nvm"
export NVM_LAZY_LOAD=true

# zsh plugins
plugins=(
   zsh-nvm
   fzf-tab
   zsh-autosuggestions
   shellfirm
   autoupdate
   zsh-syntax-highlighting
)
export DISABLE_AUTO_UPDATE=true
export ZSH_DISABLE_COMPFIX=true
source $ZSH/oh-my-zsh.sh

# Prompt
eval "$(oh-my-posh init --config $HOME/.config/oh-my-posh/oh-my-posh.toml zsh)"
#eval "$(starship init zsh)"

# history
eval "$(atuin init zsh)"
#alias history="history | cut -c 8-" # remove the line number 

# init fzf 
source ~/.config/fzf/fzf.sh

# yazi alias: when yazi is closed, cd to the directory where it was closed
yazi() {
	local tmp="$(mktemp -t "yazi-cwd.XXXXXX")" cwd
	command yazi "$@" --cwd-file="$tmp"
	IFS= read -r -d '' cwd < "$tmp"
	[ "$cwd" != "$PWD" ] && [ -d "$cwd" ] && builtin cd -- "$cwd"
	rm -f -- "$tmp"
}
yazi_widget() {
    zle -I
    yazi
    zle -U ""
    zle accept-line
}
# Bind Ctrl+F to yazi
zle -N yazi_widget
bindkey '^F' yazi_widget

# cd
eval "$(zoxide init zsh --cmd cd)"

# ls
alias ls='eza --color=auto --icons=auto --group-directories-first'
alias tree='eza --tree --color=auto --icons=auto --group-directories-first'

alias open="xdg-open"

# pyenv
export PYENV_ROOT="$HOME/.pyenv"
[[ -d $PYENV_ROOT/bin ]] && export PATH="$PYENV_ROOT/bin:$PATH"
eval "$(pyenv init - --no-rehash zsh)"

## Completion scripts setup. Remove the following line to uninstall
[[ -f /home/matteo/.dart-cli-completion/zsh-config.zsh ]] && . /home/matteo/.dart-cli-completion/zsh-config.zsh || true

# Persistent SSH agent via systemd user socket (ssh-agent.socket)
if [[ -n "$XDG_RUNTIME_DIR" ]]; then
    export SSH_AUTH_SOCK="$XDG_RUNTIME_DIR/ssh-agent.socket"
    if [[ -S "$SSH_AUTH_SOCK" && -d "$HOME/.ssh/private_keys" ]] && ! ssh-add -l &>/dev/null; then
        ssh-add -q "$HOME/.ssh/private_keys"/*(N) 2>/dev/null
    fi
fi

zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}'

export HOMEBREW_NO_ENV_HINTS=1

# Added by LM Studio CLI (lms)
export PATH="$PATH:/home/matteo/.lmstudio/bin"
# End of LM Studio CLI section


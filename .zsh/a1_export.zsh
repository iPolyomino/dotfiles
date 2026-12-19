typeset -U path PATH fpath FPATH

export EDITOR=vim
export MAKEFILES="$HOME/.Makefile"

# history setting
export HISTFILE="$HOME/.zsh_history"
export HISTSIZE=120000
export SAVEHIST=100000

# Homebrew
if [ -d /opt/homebrew ]; then
    export HOMEBREW_PREFIX="/opt/homebrew"
    export HOMEBREW_CELLAR="/opt/homebrew/Cellar"
    export HOMEBREW_REPOSITORY="/opt/homebrew"
    export PATH="/opt/homebrew/bin:/opt/homebrew/sbin:$PATH"
    FPATH="/opt/homebrew/share/zsh/site-functions:$FPATH"
fi

# codex
if [ -d "$HOME/.local/bin" ]; then
    export PATH="$HOME/.local/bin:$PATH"
fi

# Go
if [ -d "$HOME/go/bin" ]; then
    export PATH="$PATH:$HOME/go/bin"
fi

# Rust
if [ -d "$HOME/.cargo/bin" ]; then
    export PATH="$HOME/.cargo/bin:$PATH"
fi

# anyenv
if command -v anyenv >/dev/null 2>&1; then
    eval "$(anyenv init -)"
fi

# n
if command -v n >/dev/null 2>&1; then
    export N_PREFIX="$HOME/.n"
    export PATH="$N_PREFIX/bin:$PATH"
fi

# fzf
if command -v rg >/dev/null 2>&1; then
    export FZF_DEFAULT_COMMAND='rg --files --hidden --glob "!.git"'
fi

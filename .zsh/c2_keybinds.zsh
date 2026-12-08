bindkey -e

zle -N edit-command-line
bindkey '\C-x\C-e' edit-command-line

function ghq-fzf() {
    local selected_dir

    selected_dir=$(ghq list --full-path |
        fzf --query="$LBUFFER") || return

    cd -- "$selected_dir" || return

    zle reset-prompt
}

zle -N ghq-fzf
bindkey '\C-g' ghq-fzf

# fzf
if command -v fzf >/dev/null 2>&1; then
    source <(fzf --zsh)
fi

# Autosuggestions
for file in \
    /usr/share/zsh-autosuggestions/zsh-autosuggestions.zsh \
    /opt/homebrew/share/zsh-autosuggestions/zsh-autosuggestions.zsh \
    /usr/local/share/zsh-autosuggestions/zsh-autosuggestions.zsh
do
    if [ -r "$file" ]; then
        source "$file"
        break
    fi
done

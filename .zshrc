for i in ~/.zsh/*.zsh; do
    source $i
done

# SSH agent
if [ ! -S "$SSH_AUTH_SOCK" ]; then
    export SSH_AUTH_SOCK="$HOME/.ssh/agent.sock"

    if [ ! -S "$SSH_AUTH_SOCK" ]; then
        mkdir -p -m 700 "$HOME/.ssh"
        eval "$(ssh-agent -a "$SSH_AUTH_SOCK" -s)" >/dev/null
    fi
fi
